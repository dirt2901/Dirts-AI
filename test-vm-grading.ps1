#Requires -Version 5.1
<#
.SYNOPSIS
    Debug one selected deferred test run through the real VMConnect login flow,
    using the Step 1-5 HTTP bootstrap pipeline (short console command + host server).

.DESCRIPTION
    Step 6 integration:
      1. discovers the host Default Switch IP/subnet and writes .server-info.txt;
      2. builds the selected test payload and boot scripts via step-5-build.ps1;
      3. starts step-3-server.py bound only to the host Default Switch IP and adds
         the restricted VM-Grading-HTTP-8765 firewall rule;
      4. for each selected VM: snapshot, Start-VM, open VMConnect via scheduled task,
         PAUSE for the owner to log in, then open terminal and type ONLY the short
         Step-4 bootstrap command;
      5. poll http-server\incoming\<test-id>.json next to the script for the result
         (instead of guessing a fixed wait), save it under the debug results tree,
         and take a screenshot;
      6. stop/restore the VM and remove the temporary checkpoint;
      7. stop the HTTP server and remove the firewall rule in a finally block.

    No SSH, IP config per VM, username, or password is used. Model artifacts are only
    executed inside the VM, never on the host.

.PARAMETER SourceKey
    Deferred source run: f3be, cc0f, 6502plan, bfd3. Default f3be.

.PARAMETER ModelIndex
    One numbered answer file inside that run. Default 1.

.PARAMETER VmName
    Win11, Linux, GhostBSD, or All. Default All.

.PARAMETER DryRun
    Build payload/boot scripts, verify short commands, and exercise the Step-3 server
    on a loopback test port (no Hyper-V, no firewall change).

.PARAMETER KeepSnapshot
    Leave the temporary debug checkpoint after restoring it.

.PARAMETER UploadTimeoutSec
    How long to wait for the guest to upload result.json (default 180).

.PARAMETER PollIntervalMs
    How often to poll incoming folder (default 1000 ms).
#>
[CmdletBinding()]
param(
    [ValidateSet('f3be', 'cc0f', '6502plan', 'bfd3')]
    [string]$SourceKey = 'f3be',
    [ValidateRange(1, [int]::MaxValue)]
    [int]$ModelIndex = 1,
    [ValidateSet('Win11', 'Linux', 'GhostBSD', 'All')]
    [string]$VmName = 'All',
    [string]$DebugRoot = '',
    [switch]$DryRun,
    [switch]$KeepSnapshot,
    [ValidateRange(1, 100)]
    [int]$TypeDelayMs = 10,
    [ValidateRange(10, 1800)]
    [int]$UploadTimeoutSec = 180,
    [ValidateRange(100, 10000)]
    [int]$PollIntervalMs = 1000
)

$ErrorActionPreference = 'Stop'
$PlansRoot = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($DebugRoot)) { $DebugRoot = Join-Path $PlansRoot 'debug-runs' }
$HttpRoot = Join-Path $PlansRoot 'http-server'
$ServerPy = Join-Path $PlansRoot 'step-3-server.py'
$BuilderPs = Join-Path $PlansRoot 'step-5-build.ps1'
$ServerPort = 8765
$FirewallRule = 'VM-Grading-HTTP-8765'
$serverProc = $null
$serverStarted = $false

$vmInfo = [ordered]@{
    Win11    = @{ Os = 'windows' }
    Linux    = @{ Os = 'linux' }
    GhostBSD = @{ Os = 'bsd' }
}
if ($VmName -eq 'All') { $vmNames = @('Win11', 'Linux', 'GhostBSD') } else { $vmNames = @($VmName) }

function Assert-Admin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $pr = New-Object Security.Principal.WindowsPrincipal($id)
    if (-not $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        throw 'This debug run needs an elevated Administrator PowerShell. Run test-vm-grading.bat (it self-elevates).'
    }
}

function Get-DefaultSwitchInfo {
    $h = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop | Where-Object { $_.InterfaceAlias -like '*Default Switch*' -and $_.IPAddress -notlike '169.254.*' } | Select-Object -First 1
    if (-not $h) { throw 'Could not find the host vEthernet (Default Switch) IPv4 address.' }
    $p = [int]$h.PrefixLength
    $m = [uint32]0
    if ($p -gt 0) { $m = [uint32]([uint64]4294967295 - ([uint64]4294967295 -shr $p)) }
    $b = [System.Net.IPAddress]::Parse($h.IPAddress).GetAddressBytes(); [array]::Reverse($b)
    $n = [BitConverter]::ToUInt32($b, 0) -band $m
    $nb = [BitConverter]::GetBytes([uint32]$n); [array]::Reverse($nb)
    $network = (New-Object System.Net.IPAddress(,$nb)).ToString()
    return [pscustomobject]@{ Interface = $h.InterfaceAlias; Ip = $h.IPAddress; Prefix = $p; Network = $network; Subnet = "$network/$p" }
}

function Get-BootstrapCommand {
    param([string]$VMName, [string]$HostIp, [int]$Port)
    $os = $vmInfo[$VMName].Os
    if ($os -eq 'windows') {
        return "iex (iwr http://${HostIp}:${Port}/boot.ps1 -UseBasicParsing).Content"
    } elseif ($VMName -eq 'Linux') {
        return "(wget -qO- http://${HostIp}:${Port}/boot.sh || curl -fsS http://${HostIp}:${Port}/boot.sh) | sh"
    } else {
        return "fetch -q -o - http://${HostIp}:${Port}/boot.sh | sh"
    }
}

function Get-FreeLoopbackPort {
    param([int]$Start = 18765)
    foreach ($p in $Start..($Start + 60)) {
        $l = $null
        try {
            $l = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::Loopback, $p)
            $l.Start(); $l.Stop(); return $p
        } catch {
            if ($l) { try { $l.Stop() } catch { } }
        }
    }
    throw 'No free loopback port found for DryRun server test.'
}

function Wait-HttpUrl {
    param([string]$Url, [int]$TimeoutSec = 10)
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    while ((Get-Date) -lt $deadline) {
        try { return Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 2 } catch { Start-Sleep -Milliseconds 300 }
    }
    return $null
}

function Start-EndpointServer {
    param([string]$HostIp, [string]$Subnet, [int]$Port, [string]$Root, [string]$LogRoot)
    $existing = @(Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue)
    if ($existing.Count -gt 0) {
        throw "Port $Port is already in use. Stop any running step-2.bat/step-3.bat server first (step-3.bat stop)."
    }
    Remove-NetFirewallRule -DisplayName $FirewallRule -ErrorAction SilentlyContinue
    New-NetFirewallRule -DisplayName $FirewallRule -Direction Inbound -Protocol TCP -LocalPort $Port -LocalAddress $HostIp -RemoteAddress $Subnet -Action Allow | Out-Null
    $script:firewallStarted = $true
    $outLog = Join-Path $LogRoot 'step-3-server.out.log'
    $errLog = Join-Path $LogRoot 'step-3-server.err.log'
    if (Test-Path -LiteralPath $outLog) { Remove-Item -LiteralPath $outLog -Force }
    if (Test-Path -LiteralPath $errLog) { Remove-Item -LiteralPath $errLog -Force }
    $p = Start-Process -FilePath python -ArgumentList @($ServerPy, '--bind', $HostIp, '--port', [string]$Port, '--root', $Root) -PassThru -WindowStyle Hidden -RedirectStandardOutput $outLog -RedirectStandardError $errLog
    $script:serverProc = $p
    $h = Wait-HttpUrl -Url ("http://${HostIp}:${Port}/health") -TimeoutSec 10
    if ($null -eq $h) {
        try { if (-not $p.HasExited) { Stop-Process -Id $p.Id -Force } } catch { }
        throw "Endpoint server did not become healthy on http://${HostIp}:${Port}/health. See $errLog"
    }
    $script:serverStarted = $true
    Write-Host ("  endpoint server: http://{0}:{1}/ (PID={2})" -f $HostIp, $Port, $p.Id)
    Write-Host ("  firewall rule  : {0} (local {1}:{2} <- remote {3})" -f $FirewallRule, $HostIp, $Port, $Subnet)
}

function Stop-EndpointServer {
    if ($script:serverProc) {
        try {
            if (-not $script:serverProc.HasExited) { Stop-Process -Id $script:serverProc.Id -Force -ErrorAction SilentlyContinue }
        } catch { }
        try { $script:serverProc.WaitForExit(3000) | Out-Null } catch { }
        $script:serverProc = $null
    }
    try { Remove-NetFirewallRule -DisplayName $FirewallRule -ErrorAction SilentlyContinue } catch { }
    if ($script:serverStarted) { Write-Host '  stopped endpoint server and removed firewall rule.' }
    $script:serverStarted = $false
}

function Test-DryRunEndpointIntegration {
    param([string]$Root, [string]$ManifestTestId, $Manifest)
    $port = Get-FreeLoopbackPort
    $p = $null
    $testId = 'verify-step6-dryrun'
    $incoming = Join-Path $Root ("incoming\$testId.json")
    try {
        $p = Start-Process -FilePath python -ArgumentList @($ServerPy, '--bind', '127.0.0.1', '--port', [string]$port, '--root', $Root) -PassThru -WindowStyle Hidden
        $h = Wait-HttpUrl -Url ("http://127.0.0.1:{0}/health" -f $port) -TimeoutSec 8
        if ($null -eq $h -or ([string]$h.Content).Trim() -ne 'ok') { throw 'health endpoint failed' }
        $ep = (Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/endpoints" -f $port) -TimeoutSec 5).Content | ConvertFrom-Json
        if ([string]$ep.result_upload -notmatch '/result/') { throw 'endpoints listing missing result upload' }
        $bp = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/boot.ps1" -f $port) -TimeoutSec 5
        $bs = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/boot.sh" -f $port) -TimeoutSec 5
        $tg = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/payload.tgz" -f $port) -TimeoutSec 5
        if ($bp.RawContentLength -ne (Get-Item (Join-Path $Root 'boot.ps1')).Length) { throw 'boot.ps1 served length mismatch' }
        if ($bs.RawContentLength -ne (Get-Item (Join-Path $Root 'boot.sh')).Length) { throw 'boot.sh served length mismatch' }
        if ($tg.RawContentLength -ne (Get-Item (Join-Path $Root 'payload.tgz')).Length) { throw 'payload.tgz served length mismatch' }
        $body = ('{"test_id":"' + $testId + '","status":"pass","ran":0,"failed":0,"timeouts":0,"commands":[]}')
        $post = Invoke-WebRequest -UseBasicParsing -Method Post -Uri ("http://127.0.0.1:{0}/result/{1}" -f $port, $testId) -ContentType 'application/json' -Body $body -TimeoutSec 5
        if (-not (Test-Path -LiteralPath $incoming)) { throw 'POST result file not stored' }
        if ((Get-Content -LiteralPath $incoming -Raw).Trim() -ne $body) { throw 'POST result content mismatch' }
        $gb64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes('{"test_id":"verify-step6-dryrun-get","status":"fail"}')).TrimEnd('=').Replace('+','-').Replace('/','_')
        $get = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/result/verify-step6-dryrun-get?data={1}" -f $port, $gb64) -TimeoutSec 5
        $incomingGet = Join-Path $Root 'incoming\verify-step6-dryrun-get.json'
        if (-not (Test-Path -LiteralPath $incomingGet)) { throw 'GET fallback result not stored' }
        Remove-Item -LiteralPath $incomingGet -Force -ErrorAction SilentlyContinue
        Write-Host ("  DryRun endpoint check OK on loopback port {0}: health, endpoints, boot.ps1, boot.sh, payload.tgz, POST, GET fallback." -f $port)
    } finally {
        if ($p) { try { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue } catch { }; try { $p.WaitForExit(2000) | Out-Null } catch { } }
        if (Test-Path -LiteralPath $incoming) { Remove-Item -LiteralPath $incoming -Force -ErrorAction SilentlyContinue }
    }
}

function Get-VmConsoleWindow {
    param([string]$VMName)
    $all = @(Get-Process vmconnect -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 })
    if ($all.Count -eq 0) { throw "No VMConnect window found for $VMName." }
    $match = @($all | Where-Object { $_.MainWindowTitle -like "*$VMName*" })
    if ($match.Count -gt 0) { return $match[0] }
    return $all[0]
}
function Get-VmConsoleRect {
    param($Proc)
    $r = New-Object VmDbg32+RECT
    [void][VmDbg32]::GetWindowRect($Proc.MainWindowHandle, [ref]$r)
    return $r
}
function Focus-VmConsole {
    param($Proc)
    [void][VmDbg32]::ShowWindow($Proc.MainWindowHandle, 9)
    [void][VmDbg32]::BringWindowToTop($Proc.MainWindowHandle)
    [VmDbg32]::keybd_event(0x12, 0, 0, [UIntPtr]::Zero); [VmDbg32]::keybd_event(0x12, 0, 2, [UIntPtr]::Zero)
    [void][VmDbg32]::SetForegroundWindow($Proc.MainWindowHandle)
    Start-Sleep -Milliseconds 350
}
function Click-Rel {
    param($Proc, [int]$X, [int]$Y)
    $r = Get-VmConsoleRect $Proc
    [void][VmDbg32]::SetCursorPos($r.Left + $X, $r.Top + $Y)
    Start-Sleep -Milliseconds 150
    [VmDbg32]::mouse_event(0x0002, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 40
    [VmDbg32]::mouse_event(0x0004, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 250
}
function Send-Key {
    param([byte]$VK)
    [VmDbg32]::keybd_event($VK, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds ([Math]::Max(10, $TypeDelayMs))
    [VmDbg32]::keybd_event($VK, 0, 2, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds ([Math]::Max(10, $TypeDelayMs))
}
function Send-Chord {
    param([string[]]$Mods, [byte]$VK)
    $codes = @()
    foreach ($m in $Mods) {
        switch ($m.ToLowerInvariant()) { 'ctrl' { $codes += 0xA2 } 'alt' { $codes += 0xA4 } 'shift' { $codes += 0xA0 } 'win' { $codes += 0x5B } }
    }
    foreach ($c in $codes) { [VmDbg32]::keybd_event([byte]$c, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds 30 }
    [VmDbg32]::keybd_event($VK, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds 40
    [VmDbg32]::keybd_event($VK, 0, 2, [UIntPtr]::Zero)
    [array]::Reverse($codes)
    foreach ($c in $codes) { [VmDbg32]::keybd_event([byte]$c, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds 30 }
}
function Type-Text {
    param([string]$Text)
    foreach ($ch in $Text.ToCharArray()) {
        $v = [VmDbg32]::VkKeyScan($ch)
        if ($v -eq -1) { continue }
        $vk = [byte]($v -band 0xFF); $mods = ($v -shr 8) -band 0xFF; $shift = ($mods -band 1) -ne 0
        if ($shift) { [VmDbg32]::keybd_event(0xA0, 0, 0, [UIntPtr]::Zero) }
        [VmDbg32]::keybd_event($vk, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds $TypeDelayMs
        [VmDbg32]::keybd_event($vk, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds $TypeDelayMs
        if ($shift) { [VmDbg32]::keybd_event(0xA0, 0, 2, [UIntPtr]::Zero) }
        Start-Sleep -Milliseconds $TypeDelayMs
    }
}
function Save-VmScreenshot {
    param($Proc, [string]$Path)
    $r = Get-VmConsoleRect $Proc
    $w = $r.Right - $r.Left; $h = $r.Bottom - $r.Top
    $bmp = New-Object System.Drawing.Bitmap $w, $h
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.CopyFromScreen($r.Left, $r.Top, 0, 0, (New-Object System.Drawing.Size $w, $h))
    $g.Dispose(); $bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
    Write-Host ("  screenshot: {0}" -f $Path)
}
function Open-VmConnectWindow {
    param([string]$VMName)
    Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 700
    $taskName = "AIVM-Debug-VMConnect-$VMName"
    $action = New-ScheduledTaskAction -Execute (Join-Path $env:SystemRoot 'System32\vmconnect.exe') -Argument ("localhost {0}" -f $VMName)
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
        Write-Host ("  VMConnect window not ready for {0} (attempt {1}); retrying..." -f $VMName, $attempt)
        Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
    }
    $procsFinal = @(Get-Process vmconnect -ErrorAction SilentlyContinue)
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue
    if ($vc.Count -eq 0) {
        $diag = ($procsFinal | ForEach-Object { "PID=$($_.Id) handle=$($_.MainWindowHandle) title='$($_.MainWindowTitle)' responding=$($_.Responding)" }) -join '; '
        throw "VMConnect window did not appear for $VMName (processes: $($procsFinal.Count) $diag)."
    }
    Write-Host ("  VMConnect opened: PID={0} Title='{1}'" -f $vc[0].Id, $vc[0].MainWindowTitle)
}
function Wait-ForVmLogin {
    param([string]$VMName, [string]$BootstrapText)
    Write-Host ""
    Write-Host "================ LOGIN PAUSE ================"
    Write-Host ("Log into {0} in the VMConnect window." -f $VMName)
    Write-Host "When you are logged in at the desktop, come back here and press Enter."
    Write-Host ("Next short guest command: {0}" -f $BootstrapText)
    while ($true) {
        $answer = Read-Host ("Press Enter to continue {0} tests, or type 'abort' to stop" -f $VMName)
        if ($null -eq $answer) { $answer = '' }
        $t = $answer.Trim().ToLowerInvariant()
        if ($t -eq '' -or $t -eq 'continue' -or $t -eq 'c') { return $true }
        if ($t -eq 'abort' -or $t -eq 'a' -or $t -eq 'q' -or $t -eq 'quit') { return $false }
        Write-Host "Press Enter to continue, or type 'abort' to stop."
    }
}
function Wait-ForGuestUpload {
    param([string]$TestId, [int]$TimeoutSec, [int]$PollMs)
    $uploadPath = Join-Path $HttpRoot ("incoming\$TestId.json")
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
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
            } catch { }
        }
        Start-Sleep -Milliseconds $PollMs
    }
    return $null
}
function Invoke-ConsoleTest {
    param([string]$VMName, $Info, [string]$BootstrapText, [string]$TestId)
    $vc = Get-VmConsoleWindow -VMName $VMName
    Save-VmScreenshot -Proc $vc -Path (Join-Path $screensDir ("{0}-00-logged-in.png" -f $VMName))
    Write-Host ("  opening terminal in {0}..." -f $VMName)
    Focus-VmConsole $vc
    if ($Info.Os -eq 'windows') {
        Click-Rel -Proc $vc -X 600 -Y 170
        Send-Key -VK 0x5B
        Start-Sleep -Milliseconds 900
        Type-Text 'powershell'
        Start-Sleep -Milliseconds 1500
        Send-Key -VK 0x0D
        Start-Sleep -Seconds 5
    } else {
        Click-Rel -Proc $vc -X 500 -Y 500
        Send-Chord -Mods @('ctrl', 'alt') -VK 0x54
        Start-Sleep -Seconds 3
        Click-Rel -Proc $vc -X 500 -Y 400
    }
    Focus-VmConsole $vc
    Click-Rel -Proc $vc -X 500 -Y 400
    Save-VmScreenshot -Proc $vc -Path (Join-Path $screensDir ("{0}-01-terminal-ready.png" -f $VMName))
    $incomingFile = Join-Path $HttpRoot ("incoming\{0}.json" -f $TestId)
    if (Test-Path -LiteralPath $incomingFile) { Remove-Item -LiteralPath $incomingFile -Force -ErrorAction SilentlyContinue }
    Write-Host ("  typing short bootstrap command ({0} chars): {1}" -f $BootstrapText.Length, $BootstrapText)
    Type-Text $BootstrapText
    Start-Sleep -Milliseconds 400
    Send-Key -VK 0x0D
    Start-Sleep -Seconds 2
    Save-VmScreenshot -Proc $vc -Path (Join-Path $screensDir ("{0}-02-command-started.png" -f $VMName))
    Write-Host ("  waiting up to {0}s for upload {1} ..." -f $UploadTimeoutSec, $incomingFile)
    $found = Wait-ForGuestUpload -TestId $TestId -TimeoutSec $UploadTimeoutSec -PollMs $PollIntervalMs
    $vc2 = Get-VmConsoleWindow -VMName $VMName
    Save-VmScreenshot -Proc $vc2 -Path (Join-Path $screensDir ("{0}-03-test-result.png" -f $VMName))
    if ($null -eq $found) { throw "Timed out after $UploadTimeoutSec s waiting for guest upload: $incomingFile" }
    Write-Host ("  guest upload received: {0} bytes, status={1}, ran={2}, failed={3}, timeouts={4}" -f $found.Raw.Length, $found.Result.status, $found.Result.ran, $found.Result.failed, $found.Result.timeouts)
    return $found
}
function Save-DebugVmResult {
    param($Found, [string]$TestId, [string]$VMName, [string]$SourceFolder, [string]$SourceKey, $Manifest, [string]$BootstrapText)
    $vmTestId = '{0}-{1}' -f $VMName.ToLowerInvariant(), $TestId
    $destDir = Join-Path $DebugResults ($SourceFolder + '\vm-tests\' + $VMName + '\' + $vmTestId)
    if (Test-Path -LiteralPath $destDir) { Remove-Item -LiteralPath $destDir -Recurse -Force }
    New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    $resultPath = Join-Path $destDir 'result.json'
    Copy-Item -LiteralPath $Found.Path -Destination $resultPath -Force
    $j = $Found.Result
    $checks = @()
    foreach ($c in @($j.commands)) {
        if ($null -eq $c -or -not $c.artifact) { continue }
        $code = [int]$c.exit_code
        $checks += [ordered]@{ name = "$($c.kind) $($c.artifact)"; expected = 'exit_code 0'; actual = "exit_code $code"; pass = ($code -eq 0) }
    }
    $checksDoc = [ordered]@{ test_id = $TestId; vm = $VMName; status = [string]$j.status; checks = $checks }
    $checksPath = Join-Path $destDir 'checks.json'
    [IO.File]::WriteAllText($checksPath, ($checksDoc | ConvertTo-Json -Depth 8) + "`n", (New-Object System.Text.UTF8Encoding($false)))
    $meta = [ordered]@{
        test_id = $TestId; vm = $VMName; vm_test_id = $vmTestId
        source_key = $SourceKey; source_folder = $SourceFolder
        model = $Manifest.model; model_file = $Manifest.model_file
        bootstrap_command = $BootstrapText; saved_at = (Get-Date).ToString('o')
        incoming_upload = $Found.Path; status = [string]$j.status
    }
    $metaPath = Join-Path $destDir 'meta.json'
    [IO.File]::WriteAllText($metaPath, ($meta | ConvertTo-Json -Depth 6) + "`n", (New-Object System.Text.UTF8Encoding($false)))
    $hashes = @()
    foreach ($f in @(Get-ChildItem -LiteralPath $destDir -File | Sort-Object Name)) {
        if ($f.Name -eq 'sha256.txt') { continue }
        $h = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
        $hashes += ('{0}  {1}' -f $h, $f.Name)
    }
    [IO.File]::WriteAllText((Join-Path $destDir 'sha256.txt'), (($hashes -join "`n") + "`n"), (New-Object System.Text.UTF8Encoding($false)))
    Remove-Item -LiteralPath $Found.Path -Force -ErrorAction SilentlyContinue
    Write-Host ("  saved result: {0} (status={1})" -f $resultPath, $j.status)
    return $resultPath
}

$live = $null
$manifest = $null
try {
    $live = Get-DefaultSwitchInfo
    if (-not (Test-Path -LiteralPath $HttpRoot -PathType Container)) { New-Item -ItemType Directory -Path $HttpRoot -Force | Out-Null }
    Set-Content -LiteralPath (Join-Path $HttpRoot '.server-info.txt') -Value ("{0} {1}" -f $live.Ip, $live.Subnet) -Encoding ASCII
    if (-not (Test-Path -LiteralPath $ServerPy -PathType Leaf)) { throw "Missing endpoint server: $ServerPy" }
    if (-not (Test-Path -LiteralPath $BuilderPs -PathType Leaf)) { throw "Missing Step-5 builder: $BuilderPs" }

    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $runRoot = Join-Path $DebugRoot ("test-vm-grading-$SourceKey-$stamp")
    $DebugResults = Join-Path $runRoot 'results'
    $screensDir = Join-Path $runRoot 'screenshots'
    New-Item -ItemType Directory -Path $DebugResults, $screensDir -Force | Out-Null

    Write-Host "================ STEP 6 DEBUG (HTTP BOOTSTRAP) ================"
    Write-Host ("Source run    : {0}" -f $SourceKey)
    Write-Host ("Model index   : {0}" -f $ModelIndex)
    Write-Host ("VMs           : {0}" -f ($vmNames -join ', '))
    Write-Host ("Host URL      : http://{0}:{1}/" -f $live.Ip, $ServerPort)
    Write-Host ("Debug run dir : {0}" -f $runRoot)
    Write-Host ""

    # Step 5 rebuild for the selected test.
    Write-Host "Building payload and boot scripts via step-5-build.ps1 ..."
    $buildLog = Join-Path $runRoot 'step-5-build.log'
    $buildOut = & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $BuilderPs -SourceKey $SourceKey -ModelIndex ([string]$ModelIndex) -Port ([string]$ServerPort) -HttpRoot $HttpRoot 2>&1
    $buildCode = $LASTEXITCODE
    $buildOut | Set-Content -LiteralPath $buildLog -Encoding UTF8
    if ($buildCode -ne 0) { $buildOut | ForEach-Object { Write-Host $_ }; throw "step-5-build.ps1 failed (exit $buildCode); see $buildLog" }
    $manifestPath = Join-Path $HttpRoot 'payload\manifest.json'
    if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) { throw "Manifest missing: $manifestPath" }
    $manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $testId = [string]$manifest.test_id
    Write-Host ("Selected test : {0}  ({1} / {2})" -f $testId, $manifest.model_file, $manifest.model)
    Write-Host ("Artifacts     : {0}" -f (@($manifest.artifacts).Count))

    $bootstrap = @{}
    foreach ($vm in $vmNames) {
        $cmd = Get-BootstrapCommand -VMName $vm -HostIp $live.Ip -Port $ServerPort
        $bootstrap[$vm] = $cmd
        Write-Host ("  {0,-8} bootstrap ({1} chars): {2}" -f $vm, $cmd.Length, $cmd)
    }
    Write-Host ""

    if ($DryRun) {
        Write-Host "DryRun: exercising Step-3 endpoint server on a loopback test port and validating selected test files ..."
        Test-DryRunEndpointIntegration -Root $HttpRoot -ManifestTestId $testId -Manifest $manifest
        $paths = @('boot.ps1','boot.sh','payload.tgz','payload\run.ps1','payload\run.sh','payload\manifest.json')
        foreach ($rel in $paths) {
            $fp = Join-Path $HttpRoot $rel
            if (-not (Test-Path -LiteralPath $fp -PathType Leaf)) { throw "DryRun missing output: $fp" }
        }
        Write-Host "DryRun complete: payload, boot scripts, short commands, and endpoint server checks passed."
        exit 0
    }

    Assert-Admin
    Import-Module Hyper-V -ErrorAction Stop
    foreach ($vm in $vmNames) {
        $hv = Get-VM -Name $vm -ErrorAction Stop
        if ([string]$hv.State -ne 'Off') { throw "VM $vm is $($hv.State); stop it before starting debug." }
    }

    Add-Type -AssemblyName System.Drawing
    if (-not ('VmDbg32' -as [type])) {
        Add-Type @"
using System;
using System.Runtime.InteropServices;
public class VmDbg32 {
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

    Start-EndpointServer -HostIp $live.Ip -Subnet $live.Subnet -Port $ServerPort -Root $HttpRoot -LogRoot $runRoot
} catch {
    Stop-EndpointServer
    throw
}

$snapName = "debug-pre-gforth-tests-$((Get-Date -Format 'yyyyMMdd-HHmmss'))"
$overallCode = 0
try {
    foreach ($vm in $vmNames) {
        Write-Host ""
        Write-Host ("################ {0} ################" -f $vm)
        $snapCreated = $false
        $resultSaved = $false
        try {
            $v = Get-VM -Name $vm -ErrorAction Stop
            if ([string]$v.State -ne 'Off') {
                Write-Host ("  {0} is {1}; stopping before checkpoint..." -f $vm, $v.State)
                try { Stop-VM -Name $vm -Force -ErrorAction SilentlyContinue | Out-Null } catch { }
                $deadline = (Get-Date).AddSeconds(60)
                while ((Get-VM -Name $vm).State -ne 'Off' -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 1 }
                if ((Get-VM -Name $vm).State -ne 'Off') { Stop-VM -Name $vm -TurnOff -Force | Out-Null; Start-Sleep -Seconds 2 }
            }
            $existing = @(Get-VMCheckpoint -VMName $vm -ErrorAction SilentlyContinue | Where-Object { $_.Name -eq $snapName })
            if ($existing.Count -gt 0) { throw "Debug checkpoint already exists: $snapName" }
            Checkpoint-VM -Name $vm -CheckpointName $snapName
            for ($i = 0; $i -lt 20; $i++) {
                Start-Sleep -Seconds 1
                if (@(Get-VMCheckpoint -VMName $vm -Name $snapName -ErrorAction SilentlyContinue).Count -ge 1) { break }
            }
            if (@(Get-VMCheckpoint -VMName $vm -Name $snapName -ErrorAction SilentlyContinue).Count -lt 1) { throw "Checkpoint was not created: $snapName" }
            $snapCreated = $true
            Write-Host ("  checkpoint created: {0}" -f $snapName)

            Start-VM -Name $vm
            Start-Sleep -Seconds 3
            Write-Host ("  {0} state: {1}" -f $vm, (Get-VM -Name $vm).State)
            Open-VmConnectWindow -VMName $vm
            if (-not (Wait-ForVmLogin -VMName $vm -BootstrapText $bootstrap[$vm])) { throw "Aborted by owner at login prompt for $vm." }
            Start-Sleep -Seconds 2
            $found = Invoke-ConsoleTest -VMName $vm -Info $vmInfo[$vm] -BootstrapText $bootstrap[$vm] -TestId $testId
            $saved = Save-DebugVmResult -Found $found -TestId $testId -VMName $vm -SourceFolder $manifest.source_folder -SourceKey $SourceKey -Manifest $manifest -BootstrapText $bootstrap[$vm]
            $resultSaved = $true
            if ([string]$found.Result.status -ne 'pass') { Write-Host ("  result status is {0} (not pass)" -f $found.Result.status) }
        } catch {
            $overallCode = 1
            Write-Host ("  FAILED on {0}: {1}" -f $vm, $_.Exception.Message)
        } finally {
            if ($snapCreated) {
                try {
                    try { Stop-VM -Name $vm -Force -ErrorAction SilentlyContinue | Out-Null } catch { }
                    $deadline = (Get-Date).AddSeconds(45)
                    while ((Get-VM -Name $vm).State -ne 'Off' -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 1 }
                    if ((Get-VM -Name $vm).State -ne 'Off') { Stop-VM -Name $vm -TurnOff -Force | Out-Null; Start-Sleep -Seconds 2 }
                    Restore-VMCheckpoint -VMName $vm -Name $snapName -Confirm:$false
                    for ($i = 0; $i -lt 20; $i++) {
                        Start-Sleep -Seconds 1
                        $st = [string](Get-VM -Name $vm).State
                        $ck = @(Get-VMCheckpoint -VMName $vm -Name $snapName -ErrorAction SilentlyContinue)
                        if ($st -eq 'Off' -and $ck.Count -ge 1) { break }
                    }
                    Write-Host ("  reverted {0}: state={1}, snapshot={2}" -f $vm, (Get-VM -Name $vm).State, $snapName)
                    if (-not $KeepSnapshot) {
                        try {
                            Remove-VMCheckpoint -VMName $vm -Name $snapName -Confirm:$false -ErrorAction Stop
                            for ($i = 0; $i -lt 60; $i++) {
                                Start-Sleep -Seconds 1
                                if (@(Get-VMCheckpoint -VMName $vm -Name $snapName -ErrorAction SilentlyContinue).Count -eq 0) { break }
                            }
                            Write-Host ("  removed temporary debug checkpoint: {0}" -f $snapName)
                        } catch {
                            Write-Host ("  WARNING: could not remove temporary checkpoint {0}: {1}" -f $snapName, $_.Exception.Message)
                        }
                    }
                } catch {
                    Write-Host ("  WARNING: revert/cleanup failed for {0}: {1}" -f $vm, $_.Exception.Message)
                    $overallCode = 1
                }
            }
            Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
        }
    }
} finally {
    Stop-EndpointServer
}
Write-Host ""
Write-Host ("Debug HTTP-bootstrap run finished with exit code {0}" -f $overallCode)
Write-Host ("Debug run dir  : {0}" -f $runRoot)
Write-Host ("Results saved  : {0}" -f $DebugResults)
Write-Host ("Screenshots    : {0}" -f $screensDir)
exit $overallCode
