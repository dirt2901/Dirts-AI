# test.ps1 - run the NIAH installer inside every Hyper-V VM for testing.
#
# Uses the ai-vm-framework Hyper-V conventions:
#   - VMs: Win11, Linux, GhostBSD (or all Hyper-V VMs found, known names first)
#   - one temporary pre-test checkpoint per VM while the VM is Off
#   - Default Switch network and a restricted temporary host HTTP server
#   - VMConnect login pause, then a short bootstrap command typed into the guest
#   - guest runs the installer unattended and POSTs the result back to the host
#   - VM is stopped, restored to the pre-test checkpoint, and verified Off
#   - the temporary checkpoint is removed after the restore (unless -KeepSnapshot)
#
# Must run elevated (test.bat self-elevates). By default the installer pulls the
# NIAH app files from GitHub inside each guest, so guests need Default Switch
# internet access and may show a sudo/UAC prompt for dependency installs.
#
# Examples:
#   .\test.bat
#   .\test.bat -SkipLoginPrompt
#   .\test.bat -VMNames Win11,Linux,GhostBSD
#   .\test.bat -DryRun
#   .\test.bat -KeepSnapshot
[CmdletBinding()]
param(
    [string[]]$VMNames = @(),
    [string]$SourceDir = '',
    [string]$WorkRoot = '',
    [int]$Port = 8765,
    [ValidateRange(30, 14400)]
    [int]$InstallTimeoutSec = 1800,
    [ValidateRange(1, 500)]
    [int]$TypeDelayMs = 15,
    [switch]$SkipLoginPrompt,
    [switch]$KeepSnapshot,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
$ScriptRoot = $PSScriptRoot
$RunStamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$SnapshotPrefix = "pre-niah-install-test-$RunStamp"

if ([string]::IsNullOrWhiteSpace($WorkRoot)) {
    $WorkRoot = Join-Path $ScriptRoot ("vm-test-run-$RunStamp")
}
if ([string]::IsNullOrWhiteSpace($SourceDir)) {
    if (Test-Path -LiteralPath (Join-Path $ScriptRoot 'install.ps1')) {
        $SourceDir = $ScriptRoot
    } else {
        $SourceDir = 'C:\Users\dirt\projects\niah'
    }
}

$HttpRoot = Join-Path $WorkRoot 'http'
$Incoming = Join-Path $HttpRoot 'incoming'
$ResultsRoot = Join-Path $WorkRoot 'results'
$LogRoot = Join-Path $WorkRoot 'logs'
$ScreensDir = Join-Path $WorkRoot 'screenshots'
$ServerPy = Join-Path $ScriptRoot 'test-server.py'
$LogFile = $null
$FirewallRule = "NIAH-Installer-Test-HTTP-$Port"
$ServerProc = $null
$ServerStarted = $false
$SummaryRows = New-Object System.Collections.Generic.List[object]

function Initialize-WorkDirs {
    foreach ($d in @($WorkRoot, $HttpRoot, $Incoming, $ResultsRoot, $LogRoot, $ScreensDir)) {
        New-Item -ItemType Directory -Force -Path $d | Out-Null
    }
    $script:LogFile = Join-Path $LogRoot ("niah-install-vm-test-{0}.log" -f $RunStamp)
}

function Write-Log {
    param([string]$Message, [ValidateSet('INFO', 'WARN', 'ERROR')][string]$Level = 'INFO')
    $line = "[{0}] [{1}] {2}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $Level, $Message
    if ($Level -eq 'ERROR') { Write-Host $line -ForegroundColor Red }
    elseif ($Level -eq 'WARN') { Write-Host $line -ForegroundColor Yellow }
    else { Write-Host $line }
    if ($script:LogFile) {
        try { Add-Content -LiteralPath $script:LogFile -Value $line -Encoding UTF8 } catch {}
    }
}

function Write-Section {
    param([string]$Title)
    Write-Host ''
    Write-Host ('=' * 78) -ForegroundColor Cyan
    Write-Host $Title -ForegroundColor Cyan
    Write-Host ('=' * 78) -ForegroundColor Cyan
}

function Write-Utf8NoBom {
    param([string]$Path, [string]$Text)
    [IO.File]::WriteAllText($Path, $Text, (New-Object System.Text.UTF8Encoding($false)))
}

function Assert-Admin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $pr = New-Object Security.Principal.WindowsPrincipal($id)
    if (-not $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        throw 'This script needs an elevated Administrator PowerShell. Run test.bat (it self-elevates).'
    }
}

function Get-DefaultSwitchInfo {
    $h = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop |
        Where-Object { $_.InterfaceAlias -like '*Default Switch*' -and $_.IPAddress -notlike '169.254.*' } |
        Select-Object -First 1
    if (-not $h) { throw 'Could not find the host vEthernet (Default Switch) IPv4 address.' }
    $p = [int]$h.PrefixLength
    $m = [uint32]0
    if ($p -gt 0) { $m = [uint32]([uint64]4294967295 - ([uint64]4294967295 -shr $p)) }
    $b = [System.Net.IPAddress]::Parse($h.IPAddress).GetAddressBytes()
    [array]::Reverse($b)
    $n = [BitConverter]::ToUInt32($b, 0) -band $m
    $nb = [BitConverter]::GetBytes([uint32]$n)
    [array]::Reverse($nb)
    $network = (New-Object System.Net.IPAddress(,$nb)).ToString()
    return [pscustomobject]@{ Interface = $h.InterfaceAlias; Ip = $h.IPAddress; Prefix = $p; Network = $network; Subnet = "$network/$p" }
}

function Get-VmGuestOs {
    param([string]$Name)
    if ($Name -ieq 'Win11' -or $Name -match '(?i)win') { return 'windows' }
    if ($Name -ieq 'Linux' -or $Name -match '(?i)linux|ubuntu|debian|fedora|centos|rhel') { return 'linux' }
    if ($Name -ieq 'GhostBSD' -or $Name -match '(?i)bsd|freebsd|ghostbsd') { return 'bsd' }
    return $null
}

function Get-VmTestList {
    $all = @(Get-VM -ErrorAction Stop)
    $selected = @()
    if ($VMNames.Count -gt 0) {
        foreach ($n in $VMNames) {
            $found = @($all | Where-Object { $_.Name -eq $n })
            if ($found.Count -eq 0) { throw "VM not found: $n" }
            $selected += $found[0].Name
        }
    } else {
        foreach ($known in @('Win11', 'Linux', 'GhostBSD')) {
            if (@($all | Where-Object { $_.Name -eq $known }).Count -gt 0) { $selected += $known }
        }
        foreach ($other in @($all | Where-Object { $_.Name -notin @('Win11', 'Linux', 'GhostBSD') -and $_.Name -notin $selected } | Sort-Object Name)) {
            $selected += $other.Name
        }
    }
    $list = @()
    foreach ($name in $selected) {
        $os = Get-VmGuestOs $name
        if (-not $os) { throw "Cannot determine guest OS for VM '$name'. Known names: Win11, Linux, GhostBSD." }
        $testId = ($name.ToLowerInvariant() -replace '[^a-z0-9]+', '-')
        $list += [pscustomobject]@{ Name = $name; GuestOs = $os; TestId = $testId }
    }
    return $list
}

function Get-VmBootstrapCommand {
    param($VmInfo, [string]$HostIp, [int]$HttpPort)
    $base = "http://${HostIp}:${HttpPort}"
    if ($VmInfo.GuestOs -eq 'windows') {
        return "iex (iwr $base/boot-$($VmInfo.TestId).ps1 -UseBasicParsing).Content"
    }
    if ($VmInfo.GuestOs -eq 'linux') {
        return "(wget -qO- $base/boot-$($VmInfo.TestId).sh || curl -fsS $base/boot-$($VmInfo.TestId).sh) | sh"
    }
    return "fetch -q -o - $base/boot-$($VmInfo.TestId).sh | sh"
}

function Wait-HttpUrl {
    param([string]$Url, [int]$TimeoutSec = 10)
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    while ((Get-Date) -lt $deadline) {
        try { return Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 2 } catch { Start-Sleep -Milliseconds 300 }
    }
    return $null
}

function Start-TestServer {
    param([string]$HostIp, [string]$Subnet, [int]$HttpPort, [string]$Root, [string]$Logs)
    $existing = @(Get-NetTCPConnection -LocalPort $HttpPort -State Listen -ErrorAction SilentlyContinue)
    if ($existing.Count -gt 0) {
        throw "Port $HttpPort is already in use. Stop the other server or pass a different -Port."
    }
    $pythonExe = (Get-Command python -ErrorAction Stop).Source
    Remove-NetFirewallRule -DisplayName $FirewallRule -ErrorAction SilentlyContinue
    New-NetFirewallRule -DisplayName $FirewallRule -Direction Inbound -Protocol TCP -LocalPort $HttpPort -LocalAddress $HostIp -RemoteAddress $Subnet -Action Allow | Out-Null
    $script:FirewallStarted = $true
    $outLog = Join-Path $Logs 'test-server.out.log'
    $errLog = Join-Path $Logs 'test-server.err.log'
    if (Test-Path -LiteralPath $outLog) { Remove-Item -LiteralPath $outLog -Force }
    if (Test-Path -LiteralPath $errLog) { Remove-Item -LiteralPath $errLog -Force }
    $p = Start-Process -FilePath $pythonExe -ArgumentList @($ServerPy, '--bind', $HostIp, '--port', [string]$HttpPort, '--root', $Root) -PassThru -WindowStyle Hidden -RedirectStandardOutput $outLog -RedirectStandardError $errLog
    $script:ServerProc = $p
    $h = Wait-HttpUrl -Url ("http://${HostIp}:${HttpPort}/health") -TimeoutSec 10
    if ($null -eq $h -or ([string]$h.Content).Trim() -ne 'ok') {
        try { if (-not $p.HasExited) { Stop-Process -Id $p.Id -Force } } catch {}
        throw "Test HTTP server did not become healthy on http://${HostIp}:${HttpPort}/health. See $errLog"
    }
    $script:ServerStarted = $true
    Write-Log ("HTTP test server: http://${HostIp}:${HttpPort}/ (PID=$($p.Id)); firewall rule $FirewallRule limited to $Subnet")
}

function Stop-TestServer {
    if ($script:ServerProc) {
        try { if (-not $script:ServerProc.HasExited) { Stop-Process -Id $script:ServerProc.Id -Force -ErrorAction SilentlyContinue } } catch {}
        try { $script:ServerProc.WaitForExit(3000) | Out-Null } catch {}
        $script:ServerProc = $null
    }
    try { Remove-NetFirewallRule -DisplayName $FirewallRule -ErrorAction SilentlyContinue } catch {}
    if ($script:ServerStarted) { Write-Log 'Stopped test HTTP server and removed temporary firewall rule.' }
    $script:ServerStarted = $false
}

function New-TestPayload {
    param(
        [object[]]$VmInfos,
        [string]$HostIp,
        [int]$HttpPort,
        [string]$Root,
        [string]$Source,
        [int]$TimeoutSec
    )
    foreach ($f in @('install.ps1', 'install.bat', 'install.sh')) {
        $p = Join-Path $Source $f
        if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Installer source file missing: $p" }
        Copy-Item -LiteralPath $p -Destination (Join-Path $Root $f) -Force
    }
    $reportSrc = Join-Path $ScriptRoot 'test-report-posix.py'
    if (-not (Test-Path -LiteralPath $reportSrc -PathType Leaf)) { throw "Missing helper: $reportSrc" }
    Copy-Item -LiteralPath $reportSrc -Destination (Join-Path $Root 'test-report-posix.py') -Force

    $bootPsSrc = Join-Path $ScriptRoot 'test-boot.ps1'
    $bootShSrc = Join-Path $ScriptRoot 'test-boot.sh'
    if (-not (Test-Path -LiteralPath $bootPsSrc -PathType Leaf)) { throw "Missing template: $bootPsSrc" }
    if (-not (Test-Path -LiteralPath $bootShSrc -PathType Leaf)) { throw "Missing template: $bootShSrc" }
    $baseUrl = "http://${HostIp}:${HttpPort}"
    foreach ($vm in $VmInfos) {
        if ($vm.GuestOs -eq 'windows') {
            $text = [IO.File]::ReadAllText($bootPsSrc)
            $text = $text.Replace('@@BASE@@', $baseUrl).Replace('@@VMNAME@@', $vm.Name).Replace('@@TESTID@@', $vm.TestId).Replace('@@TIMEOUTSEC@@', [string]$TimeoutSec)
            Write-Utf8NoBom -Path (Join-Path $Root ("boot-{0}.ps1" -f $vm.TestId)) -Text $text
        } else {
            $text = [IO.File]::ReadAllText($bootShSrc)
            $text = $text.Replace('@@BASE@@', $baseUrl).Replace('@@VMNAME@@', $vm.Name).Replace('@@TESTID@@', $vm.TestId).Replace('@@GUESTOS@@', $vm.GuestOs).Replace('@@TIMEOUTSEC@@', [string]$TimeoutSec)
            Write-Utf8NoBom -Path (Join-Path $Root ("boot-{0}.sh" -f $vm.TestId)) -Text $text
        }
    }
    Write-Log ("Prepared payload in $Root for: " + (($VmInfos | ForEach-Object { $_.Name }) -join ', '))
}

# --- Hyper-V snapshot / restore -------------------------------------------

function Get-HyperVSnapshot {
    param([string]$VmName, [string]$Name)
    return @(Get-VMCheckpoint -VMName $VmName -Name $Name -ErrorAction SilentlyContinue)
}

function Ensure-VmOff {
    param([string]$VmName)
    $vm = Get-VM -Name $VmName -ErrorAction Stop
    if ([string]$vm.State -eq 'Off') { return }
    Write-Log ("VM {0} is {1}; stopping it before the pre-test checkpoint." -f $VmName, $vm.State) 'WARN'
    try { Stop-VM -Name $VmName -Force -ErrorAction SilentlyContinue | Out-Null } catch {}
    $deadline = (Get-Date).AddSeconds(60)
    while ((Get-VM -Name $VmName).State -ne 'Off' -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 1 }
    if ((Get-VM -Name $VmName).State -ne 'Off') {
        Stop-VM -Name $VmName -TurnOff -Force -ErrorAction SilentlyContinue | Out-Null
        Start-Sleep -Seconds 2
    }
    if ((Get-VM -Name $VmName).State -ne 'Off') { throw "VM $VmName did not reach Off state." }
}

function New-PreTestSnapshot {
    param([string]$VmName, [string]$Name)
    $vm = Get-VM -Name $VmName -ErrorAction Stop
    if ([string]$vm.State -ne 'Off') { throw "VM $VmName is $($vm.State); it must be Off before creating the pre-test snapshot." }
    $existing = @(Get-HyperVSnapshot -VmName $VmName -Name $Name)
    if ($existing.Count -gt 0) { throw "Checkpoint '$Name' already exists on $VmName; refusing to overwrite it." }
    $allNames = @(Get-VMCheckpoint -VMName $VmName -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
    Write-Log ("{0}: existing checkpoints: {1}" -f $VmName, $(if ($allNames.Count -gt 0) { $allNames -join ', ' } else { '(none)' }))
    Write-Log ("Checkpoint-VM -Name {0} -CheckpointName {1}" -f $VmName, $Name)
    Checkpoint-VM -Name $VmName -CheckpointName $Name
    $verified = @()
    for ($i = 0; $i -lt 30; $i++) {
        Start-Sleep -Seconds 1
        $verified = @(Get-HyperVSnapshot -VmName $VmName -Name $Name)
        if ($verified.Count -ge 1) { break }
    }
    if ($verified.Count -lt 1) { throw "Checkpoint '$Name' was not found on $VmName after creation." }
    Write-Log ("Snapshot verified: {0} '{1}' created {2}" -f $VmName, $Name, $verified[0].CreationTime)
}

function Restore-PreTestSnapshot {
    param([string]$VmName, [string]$Name)
    Write-Log ("Restoring {0} to checkpoint '{1}'..." -f $VmName, $Name)
    try { Stop-VM -Name $VmName -TurnOff -Force -ErrorAction SilentlyContinue | Out-Null } catch {}
    Restore-VMCheckpoint -VMName $VmName -Name $Name -Confirm:$false
    $vmNow = $null
    $snap = @()
    for ($i = 0; $i -lt 30; $i++) {
        Start-Sleep -Seconds 1
        $vmNow = Get-VM -Name $VmName
        $snap = @(Get-HyperVSnapshot -VmName $VmName -Name $Name)
        if ([string]$vmNow.State -eq 'Off' -and $snap.Count -ge 1) { break }
    }
    if ([string]$vmNow.State -ne 'Off') { throw "VM $VmName is $($vmNow.State) after restore (expected Off)." }
    if ($snap.Count -lt 1) { throw "Snapshot '$Name' missing from $VmName after restore." }
    Write-Log ("Restored and verified: {0} State={1} snapshot='{2}'" -f $VmName, $vmNow.State, $Name)
}

function Remove-TempSnapshot {
    param([string]$VmName, [string]$Name)
    try {
        Remove-VMCheckpoint -VMName $VmName -Name $Name -Confirm:$false -ErrorAction Stop
        for ($i = 0; $i -lt 60; $i++) {
            Start-Sleep -Seconds 1
            if (@(Get-HyperVSnapshot -VmName $VmName -Name $Name).Count -eq 0) { break }
        }
        if (@(Get-HyperVSnapshot -VmName $VmName -Name $Name).Count -eq 0) {
            Write-Log ("Removed temporary checkpoint '{0}' from {1}." -f $Name, $VmName)
        } else {
            Write-Log ("Temporary checkpoint '{0}' is still listed on {1} after removal." -f $Name, $VmName) 'WARN'
        }
    } catch {
        Write-Log ("Could not remove temporary checkpoint '{0}' on {1}: {2}" -f $Name, $VmName, $_.Exception.Message) 'WARN'
    }
}

function Initialize-VmNetwork {
    param([string]$VmName, [string]$SwitchName = 'Default Switch')
    $adapters = @(Get-VMNetworkAdapter -VMName $VmName -ErrorAction SilentlyContinue)
    if ($adapters.Count -eq 0) {
        Write-Log ("{0}: no network adapter; adding one on '{1}'." -f $VmName, $SwitchName)
        Add-VMNetworkAdapter -VMName $VmName -Name Ethernet -SwitchName $SwitchName | Out-Null
    } elseif (-not (@($adapters | Where-Object { [string]$_.SwitchName -eq $SwitchName }).Count -gt 0)) {
        Write-Log ("{0}: connecting network adapter to '{1}'." -f $VmName, $SwitchName)
        Connect-VMNetworkAdapter -VMName $VmName -SwitchName $SwitchName | Out-Null
    }
    Start-Sleep -Milliseconds 500
    foreach ($a in @(Get-VMNetworkAdapter -VMName $VmName -ErrorAction SilentlyContinue)) {
        Write-Log ("  {0} NIC {1}: switch='{2}' status='{3}'" -f $VmName, $a.Name, $a.SwitchName, $a.Status)
    }
}

# --- VMConnect console helpers --------------------------------------------

function Initialize-ConsoleInput {
    Add-Type -AssemblyName System.Drawing
    if (-not ('NiahVmInput32' -as [type])) {
        Add-Type @"
using System;
using System.Runtime.InteropServices;
public class NiahVmInput32 {
    [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr hWnd, out RECT lpRect);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    [DllImport("user32.dll")] public static extern bool BringWindowToTop(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
    [DllImport("user32.dll")] public static extern bool SetCursorPos(int X, int Y);
    [DllImport("user32.dll")] public static extern void mouse_event(uint dwFlags, uint dx, uint dy, uint dwData, UIntPtr dwExtraInfo);
    [DllImport("user32.dll")] public static extern void keybd_event(byte bVk, byte bScan, uint dwFlags, UIntPtr dwExtraInfo);
    [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern short VkKeyScan(char ch);
}
"@
    }
}

function Get-ConsoleWindow {
    param([string]$VmName)
    $all = @(Get-Process vmconnect -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 })
    if ($all.Count -eq 0) { throw "No VMConnect window found for $VmName." }
    $match = @($all | Where-Object { $_.MainWindowTitle -like "*$VmName*" })
    if ($match.Count -gt 0) { return $match[0] }
    return $all[0]
}

function Get-ConsoleRect {
    param($Proc)
    $r = New-Object NiahVmInput32+RECT
    [void][NiahVmInput32]::GetWindowRect($Proc.MainWindowHandle, [ref]$r)
    return $r
}

function Focus-Console {
    param($Proc)
    [void][NiahVmInput32]::ShowWindow($Proc.MainWindowHandle, 9)
    [void][NiahVmInput32]::BringWindowToTop($Proc.MainWindowHandle)
    [NiahVmInput32]::keybd_event(0x12, 0, 0, [UIntPtr]::Zero)
    [NiahVmInput32]::keybd_event(0x12, 0, 2, [UIntPtr]::Zero)
    [void][NiahVmInput32]::SetForegroundWindow($Proc.MainWindowHandle)
    Start-Sleep -Milliseconds 350
}

function Click-ConsoleRel {
    param($Proc, [int]$X, [int]$Y)
    $r = Get-ConsoleRect $Proc
    [void][NiahVmInput32]::SetCursorPos($r.Left + $X, $r.Top + $Y)
    Start-Sleep -Milliseconds 150
    [NiahVmInput32]::mouse_event(0x0002, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 40
    [NiahVmInput32]::mouse_event(0x0004, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 250
}

function Send-Key {
    param([byte]$VK)
    [NiahVmInput32]::keybd_event($VK, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds ([Math]::Max(10, $TypeDelayMs))
    [NiahVmInput32]::keybd_event($VK, 0, 2, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds ([Math]::Max(10, $TypeDelayMs))
}

function Send-Chord {
    param([string[]]$Mods, [byte]$VK)
    $codes = @()
    foreach ($m in $Mods) {
        switch ($m.ToLowerInvariant()) {
            'ctrl' { $codes += 0xA2 }
            'alt' { $codes += 0xA4 }
            'shift' { $codes += 0xA0 }
            'win' { $codes += 0x5B }
        }
    }
    foreach ($c in $codes) { [NiahVmInput32]::keybd_event([byte]$c, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds 30 }
    [NiahVmInput32]::keybd_event($VK, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 40
    [NiahVmInput32]::keybd_event($VK, 0, 2, [UIntPtr]::Zero)
    [array]::Reverse($codes)
    foreach ($c in $codes) { [NiahVmInput32]::keybd_event([byte]$c, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds 30 }
}

function Type-ConsoleText {
    param([string]$Text)
    foreach ($ch in $Text.ToCharArray()) {
        $v = [NiahVmInput32]::VkKeyScan($ch)
        if ($v -eq -1) { continue }
        $vk = [byte]($v -band 0xFF)
        $mods = ($v -shr 8) -band 0xFF
        $shift = ($mods -band 1) -ne 0
        if ($shift) { [NiahVmInput32]::keybd_event(0xA0, 0, 0, [UIntPtr]::Zero) }
        [NiahVmInput32]::keybd_event($vk, 0, 0, [UIntPtr]::Zero)
        Start-Sleep -Milliseconds $TypeDelayMs
        [NiahVmInput32]::keybd_event($vk, 0, 2, [UIntPtr]::Zero)
        Start-Sleep -Milliseconds $TypeDelayMs
        if ($shift) { [NiahVmInput32]::keybd_event(0xA0, 0, 2, [UIntPtr]::Zero) }
        Start-Sleep -Milliseconds $TypeDelayMs
    }
}

function Save-ConsoleScreenshot {
    param($Proc, [string]$Path)
    try {
        $r = Get-ConsoleRect $Proc
        $w = $r.Right - $r.Left
        $h = $r.Bottom - $r.Top
        if ($w -le 0 -or $h -le 0) { return }
        $bmp = New-Object System.Drawing.Bitmap $w, $h
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.CopyFromScreen($r.Left, $r.Top, 0, 0, (New-Object System.Drawing.Size $w, $h))
        $g.Dispose()
        $bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)
        $bmp.Dispose()
    } catch {}
}

function Open-VmConsoleWindow {
    param([string]$VmName)
    Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 700
    $taskName = "NIAH-VMConnect-$VmName"
    $action = New-ScheduledTaskAction -Execute (Join-Path $env:SystemRoot 'System32\vmconnect.exe') -Argument ("localhost {0}" -f $VmName)
    $principal = New-ScheduledTaskPrincipal -UserId ("{0}\{1}" -f $env:USERDOMAIN, $env:USERNAME) -LogonType Interactive -RunLevel Highest
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
    Register-ScheduledTask -TaskName $taskName -Action $action -Principal $principal -Settings $settings -Force | Out-Null
    $vc = @()
    for ($attempt = 1; $attempt -le 2; $attempt++) {
        Start-ScheduledTask -TaskName $taskName
        $started = Get-Date
        $kicked = $false
        $deadline = $started.AddSeconds(30)
        while ((Get-Date) -lt $deadline) {
            Start-Sleep -Milliseconds 500
            $procs = @(Get-Process vmconnect -ErrorAction SilentlyContinue)
            $vc = @($procs | Where-Object { $_.MainWindowHandle -ne 0 })
            if ($vc.Count -gt 0) { break }
            if (-not $kicked -and $procs.Count -eq 0 -and ((Get-Date) - $started).TotalSeconds -ge 8) {
                Start-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue
                $kicked = $true
            }
        }
        if ($vc.Count -gt 0) { break }
        Write-Log ("VMConnect window not ready for {0} (attempt {1}); retrying..." -f $VmName, $attempt) 'WARN'
        Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
    }
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue
    if ($vc.Count -eq 0) { throw "VMConnect window did not appear for $VmName." }
    Write-Log ("Opened VMConnect window for {0}: PID={1}" -f $VmName, $vc[0].Id)
}

function Wait-VmLogin {
    param([string]$VmName, [string]$BootstrapText)
    if ($SkipLoginPrompt) {
        Write-Log ("Login prompt skipped for {0} (-SkipLoginPrompt)." -f $VmName)
        return $true
    }
    Write-Host ''
    Write-Host '================ VM LOGIN PAUSE ================' -ForegroundColor Yellow
    Write-Host ("Log into {0} in the VMConnect window." -f $VmName)
    Write-Host 'When the guest desktop is ready, come back here and press Enter.'
    Write-Host 'If a dependency install asks for a guest sudo/UAC password, type it in the VMConnect window.'
    Write-Host ("Short bootstrap command: {0}" -f $BootstrapText)
    while ($true) {
        $answer = Read-Host ("Press Enter to run the NIAH installer test on {0}, or type 'abort' to stop" -f $VmName)
        if ($null -eq $answer) { $answer = '' }
        $t = $answer.Trim().ToLowerInvariant()
        if ($t -eq '' -or $t -eq 'continue' -or $t -eq 'c') { return $true }
        if ($t -eq 'abort' -or $t -eq 'a' -or $t -eq 'q' -or $t -eq 'quit') { return $false }
        Write-Host "Press Enter to continue, or type 'abort' to stop."
    }
}

function Invoke-ConsoleBootstrap {
    param([string]$VmName, [string]$GuestOs, [string]$BootstrapText, [string]$ScreensDir)
    $vc = Get-ConsoleWindow -VmName $VmName
    Save-ConsoleScreenshot -Proc $vc -Path (Join-Path $ScreensDir ("{0}-00-logged-in.png" -f $VmName))
    Focus-Console $vc
    if ($GuestOs -eq 'windows') {
        Click-ConsoleRel -Proc $vc -X 600 -Y 170
        Send-Key -VK 0x5B
        Start-Sleep -Milliseconds 900
        Type-ConsoleText 'powershell'
        Start-Sleep -Milliseconds 1500
        Send-Key -VK 0x0D
        Start-Sleep -Seconds 5
    } else {
        Click-ConsoleRel -Proc $vc -X 500 -Y 500
        Send-Chord -Mods @('ctrl', 'alt') -VK 0x54
        Start-Sleep -Seconds 3
        Click-ConsoleRel -Proc $vc -X 500 -Y 400
    }
    Focus-Console $vc
    Click-ConsoleRel -Proc $vc -X 500 -Y 400
    Save-ConsoleScreenshot -Proc $vc -Path (Join-Path $ScreensDir ("{0}-01-terminal-ready.png" -f $VmName))
    Write-Log ("Typing bootstrap command in {0}: {1}" -f $VmName, $BootstrapText)
    Type-ConsoleText $BootstrapText
    Start-Sleep -Milliseconds 400
    Send-Key -VK 0x0D
    Start-Sleep -Seconds 2
    $vc2 = Get-ConsoleWindow -VmName $VmName
    Save-ConsoleScreenshot -Proc $vc2 -Path (Join-Path $ScreensDir ("{0}-02-command-started.png" -f $VmName))
}

function Wait-GuestResult {
    param([string]$TestId, [int]$TimeoutSec)
    $uploadPath = Join-Path $Incoming ($TestId + '.json')
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    $lastReport = Get-Date
    while ((Get-Date) -lt $deadline) {
        if (Test-Path -LiteralPath $uploadPath -PathType Leaf) {
            try {
                $raw = Get-Content -LiteralPath $uploadPath -Raw -Encoding UTF8
                if ($raw.Trim()) {
                    $j = $raw | ConvertFrom-Json
                    if ([string]$j.test_id -eq $TestId) {
                        return [pscustomobject]@{ Path = $uploadPath; Raw = $raw; Result = $j }
                    }
                }
            } catch {}
        }
        if (((Get-Date) - $lastReport).TotalSeconds -ge 30) {
            Write-Log ("  waiting for guest result '{0}' ..." -f $TestId)
            $lastReport = Get-Date
        }
        Start-Sleep -Milliseconds 500
    }
    return $null
}

function Save-GuestResult {
    param($VmInfo, $Found, [string]$SnapshotName, [string]$ResultsRoot)
    $destDir = Join-Path $ResultsRoot $VmInfo.Name
    New-Item -ItemType Directory -Force -Path $destDir | Out-Null
    $dest = Join-Path $destDir 'result.json'
    Copy-Item -LiteralPath $Found.Path -Destination $dest -Force
    $j = $Found.Result
    $status = [string]$j.status
    if (-not $status) { $status = 'fail' }
    $row = [pscustomobject][ordered]@{
        timestamp    = (Get-Date).ToString('o')
        vm           = $VmInfo.Name
        guest_os     = $VmInfo.GuestOs
        snapshot     = $SnapshotName
        status       = $status
        exit_code    = $j.exit_code
        installed    = $j.installed
        post_check   = $j.post_check
        duration_s   = $j.duration_s
        result_path  = $dest
    }
    $script:SummaryRows.Add($row)
    Write-Log ("Result for {0}: status={1} exit_code={2} installed={3} post_check='{4}' duration={5}s" -f $VmInfo.Name, $status, $j.exit_code, $j.installed, $j.post_check, $j.duration_s)
    return $row
}

function Write-Summary {
    if ($script:SummaryRows.Count -gt 0) {
        $summaryPath = Join-Path $WorkRoot 'summary.csv'
        $script:SummaryRows | Export-Csv -LiteralPath $summaryPath -NoTypeInformation -Encoding UTF8
        Write-Log ("Summary written: {0}" -f $summaryPath)
    }
}

# ---------------------------------------------------------------------------
# main
# ---------------------------------------------------------------------------

$exitCode = 0
try {
    Initialize-WorkDirs
    Write-Log ("NIAH installer VM test started (run {0})" -f $RunStamp)
    Write-Log ("SourceDir: {0}" -f $SourceDir)
    Write-Log ("WorkRoot : {0}" -f $WorkRoot)
    Assert-Admin
    Import-Module Hyper-V -ErrorAction Stop

    if (-not (Test-Path -LiteralPath $SourceDir -PathType Container)) { throw "Source folder not found: $SourceDir" }
    if (-not (Test-Path -LiteralPath $ServerPy -PathType Leaf)) { throw "Missing server script: $ServerPy" }
    foreach ($need in @('install.ps1', 'install.bat', 'install.sh')) {
        if (-not (Test-Path -LiteralPath (Join-Path $SourceDir $need) -PathType Leaf)) { throw "Missing installer file: $(Join-Path $SourceDir $need)" }
    }

    $vmInfos = @(Get-VmTestList)
    if ($vmInfos.Count -eq 0) { throw 'No Hyper-V VMs found.' }
    Write-Log ("VMs to test: {0}" -f (($vmInfos | ForEach-Object { "{0} ({1})" -f $_.Name, $_.GuestOs }) -join ', '))
    Write-Log ("Snapshot name: {0}" -f $SnapshotPrefix)

    foreach ($vm in $vmInfos) {
        $state = [string]((Get-VM -Name $vm.Name).State)
        Write-Log ("  {0}: State={1}" -f $vm.Name, $state)
    }

    $drive = Get-PSDrive -Name C -ErrorAction SilentlyContinue
    if ($drive) {
        $freeGb = [math]::Round($drive.Free / 1GB, 1)
        Write-Log ("C: free space: {0} GB" -f $freeGb)
        if ($freeGb -lt 5) { throw "Only $freeGb GB free on C:; need room for checkpoints." }
        if ($freeGb -lt 20) { Write-Log 'C: free space is below 20 GB; checkpoints may need more room.' 'WARN' }
    }

    if ($DryRun) {
        Write-Section 'DRY RUN - no VM, snapshot, firewall, or file changes'
        Write-Log ("Would prepare payload from: {0}" -f $SourceDir)
        Write-Log ("Would create checkpoints named: {0}" -f $SnapshotPrefix)
        Write-Log ("Would run installer unattended (install.bat -Yes / sh install.sh --yes), timeout {0}s, then restore each VM." -f $InstallTimeoutSec)
        foreach ($vm in $vmInfos) { Write-Log ("Would test: {0} [{1}] test-id={2}" -f $vm.Name, $vm.GuestOs, $vm.TestId) }
        Write-Log 'Dry run finished.'
        exit 0
    }

    $live = Get-DefaultSwitchInfo
    Write-Log ("Default Switch: interface='{0}' host={1} subnet={2}" -f $live.Interface, $live.Ip, $live.Subnet)
    New-TestPayload -VmInfos $vmInfos -HostIp $live.Ip -HttpPort $Port -Root $HttpRoot -Source $SourceDir -TimeoutSec $InstallTimeoutSec
    Initialize-ConsoleInput
    Start-TestServer -HostIp $live.Ip -Subnet $live.Subnet -HttpPort $Port -Root $HttpRoot -Logs $LogRoot

    foreach ($vmInfo in $vmInfos) {
        Write-Section ("[{0}] installer test (guest OS: {1})" -f $vmInfo.Name, $vmInfo.GuestOs)
        $snapCreated = $false
        try {
            Ensure-VmOff -VmName $vmInfo.Name
            New-PreTestSnapshot -VmName $vmInfo.Name -Name $SnapshotPrefix
            $snapCreated = $true

            $bootstrap = Get-VmBootstrapCommand -VmInfo $vmInfo -HostIp $live.Ip -HttpPort $Port
            Initialize-VmNetwork -VmName $vmInfo.Name
            Write-Log ("Starting VM {0}..." -f $vmInfo.Name)
            Start-VM -Name $vmInfo.Name
            $deadline = (Get-Date).AddSeconds(60)
            while ((Get-VM -Name $vmInfo.Name).State -ne 'Running' -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 1 }
            if ((Get-VM -Name $vmInfo.Name).State -ne 'Running') { throw "VM $($vmInfo.Name) did not reach Running state." }
            Write-Log ("VM {0} is Running." -f $vmInfo.Name)

            Open-VmConsoleWindow -VmName $vmInfo.Name
            if (-not (Wait-VmLogin -VmName $vmInfo.Name -BootstrapText $bootstrap)) { throw "Aborted by owner at login prompt for $($vmInfo.Name)." }
            Start-Sleep -Seconds 2
            Invoke-ConsoleBootstrap -VmName $vmInfo.Name -GuestOs $vmInfo.GuestOs -BootstrapText $bootstrap -ScreensDir $ScreensDir

            Write-Log ("Waiting up to {0}s for guest result '{1}'..." -f $InstallTimeoutSec, $vmInfo.TestId)
            $found = Wait-GuestResult -TestId $vmInfo.TestId -TimeoutSec $InstallTimeoutSec
            try {
                $vc = Get-ConsoleWindow -VmName $vmInfo.Name
                Save-ConsoleScreenshot -Proc $vc -Path (Join-Path $ScreensDir ("{0}-03-result.png" -f $vmInfo.Name))
            } catch {}
            if ($null -eq $found) { throw "Timed out waiting for guest result upload on $($vmInfo.Name)." }
            $row = Save-GuestResult -VmInfo $vmInfo -Found $found -SnapshotName $SnapshotPrefix -ResultsRoot $ResultsRoot
            if ([string]$row.status -ne 'pass') {
                $exitCode = 1
                Write-Log ("VM {0} installer test status is {1} (not pass)." -f $vmInfo.Name, $row.status) 'ERROR'
            }
        } catch {
            $exitCode = 1
            Write-Log ("FAILED on {0}: {1}" -f $vmInfo.Name, $_.Exception.Message) 'ERROR'
        } finally {
            $snapExists = @(Get-HyperVSnapshot -VmName $vmInfo.Name -Name $SnapshotPrefix).Count -gt 0
            if ($snapExists) {
                try {
                    Restore-PreTestSnapshot -VmName $vmInfo.Name -Name $SnapshotPrefix
                    if (-not $KeepSnapshot) { Remove-TempSnapshot -VmName $vmInfo.Name -Name $SnapshotPrefix }
                } catch {
                    $exitCode = 1
                    Write-Log ("RESTORE FAILED for {0}: {1}" -f $vmInfo.Name, $_.Exception.Message) 'ERROR'
                }
            } elseif ($snapCreated) {
                $exitCode = 1
                Write-Log ("Snapshot '{0}' missing from {1} before restore." -f $SnapshotPrefix, $vmInfo.Name) 'ERROR'
            }
            Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
        }
    }
} catch {
    $exitCode = 1
    Write-Log ("FATAL: {0}" -f $_.Exception.Message) 'ERROR'
} finally {
    Stop-TestServer
    Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    try { Write-Summary } catch { Write-Log ("Summary write failed: " + $_.Exception.Message) 'WARN' }
    if ($WorkRoot -and (Test-Path -LiteralPath $WorkRoot)) {
        Write-Host ''
        Write-Host ("NIAH installer VM test finished with exit code {0}" -f $exitCode)
        Write-Host ("Work folder : {0}" -f $WorkRoot)
        Write-Host ("Log         : {0}" -f $LogFile)
        Write-Host ("Results     : {0}" -f $ResultsRoot)
        Write-Host ("Screenshots : {0}" -f $ScreensDir)
    }
}
exit $exitCode
