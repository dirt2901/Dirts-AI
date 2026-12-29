<#
.SYNOPSIS
  Step 2 helper for the Morefine M900 NVMe/stornvme problem: reports NVMe/BIOS/PCIe/power/reset
  state, offers to turn PCIe ASPM power saving Off on the current power plan, and writes a report
  next to the script for Chief.

.DESCRIPTION
  Read-only checks by default. The only change it can make (with a Y/N prompt) is setting the
  current power plan's "PCI Express -> Link State Power Management (ASPM)" to Off for AC and DC
  (revert instructions are written to the report).
  It cannot update BIOS/firmware or reseat the M.2 drive - do those manually per README-step-2.txt.

.PARAMETER OutputDirectory
  Folder for Step-2-storage-report-*.txt. Defaults to the script's folder.

.PARAMETER NoPrompt
  Do not ask to change ASPM (for non-interactive/testing use).
#>
[CmdletBinding()]
param(
    [string]$OutputDirectory,
    [switch]$NoPrompt
)

$ErrorActionPreference = 'Continue'
$ProgressPreference = 'SilentlyContinue'

if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    if ($PSScriptRoot) { $OutputDirectory = $PSScriptRoot } else { $OutputDirectory = (Get-Location).Path }
}
if (-not (Test-Path -LiteralPath $OutputDirectory)) { New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null }
$OutputDirectory = (Resolve-Path -LiteralPath $OutputDirectory).Path
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$script:ReportPath = Join-Path $OutputDirectory ('Step-2-storage-report-' + $stamp + '.txt')
$script:Admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

function Write-Report { param([string]$Text = '') Add-Content -LiteralPath $script:ReportPath -Value $Text -Encoding UTF8 }
function Write-Block { param([string]$Text) if ([string]::IsNullOrWhiteSpace($Text)) { Write-Report '(none)' } else { Write-Report $Text.TrimEnd() } }
function Write-Table {
    param($Items, [int]$Width = 220)
    if ($null -eq $Items) { Write-Report '(none)'; return }
    $arr = @($Items); if ($arr.Count -eq 0) { Write-Report '(none)'; return }
    $t = ($arr | Format-Table -AutoSize | Out-String -Width $Width).TrimEnd()
    if ([string]::IsNullOrWhiteSpace($t)) { Write-Report '(none)' } else { Write-Report $t }
}
function Write-Section {
    param([string]$Title)
    Write-Host ('  ' + $Title)
    Write-Report ''
    Write-Report ('=' * 78)
    Write-Report ('== ' + $Title)
    Write-Report ('=' * 78)
}
function Get-LinkSpeedLabel { param($v)
    switch ([int]$v) {
        1 { '2.5 GT/s (Gen1)' } 2 { '5.0 GT/s (Gen2)' } 3 { '8.0 GT/s (Gen3)' }
        4 { '16.0 GT/s (Gen4)' } 5 { '32.0 GT/s (Gen5)' } 6 { '64.0 GT/s (Gen6)' }
        default { [string]$v }
    }
}

Write-Host 'Step 2 - Morefine NVMe / stornvme storage checks (report + optional ASPM Off).'
Write-Host ('Report: ' + $script:ReportPath)
Write-Host ('Running as administrator: ' + $script:Admin)

Write-Report 'STEP 2 - Morefine storage checks (NVMe / stornvme / PCIe ASPM)'
Write-Report ('Generated        : ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz'))
Write-Report ('Computer / User  : ' + $env:COMPUTERNAME + ' / ' + $env:USERNAME)
Write-Report ('Running as admin : ' + $script:Admin)
if (-not $script:Admin) { Write-Report 'WARNING: run as administrator (run the .bat and accept UAC) for firmware info, reliability counters and power changes.' }

# --- System / BIOS ----------------------------------------------------------------------------
Write-Section '1. SYSTEM / BIOS'
$cs = Get-CimInstance Win32_ComputerSystem -ErrorAction SilentlyContinue
$os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
$bios = Get-CimInstance Win32_BIOS -ErrorAction SilentlyContinue
$bb = Get-CimInstance Win32_BaseBoard -ErrorAction SilentlyContinue
if ($cs) { Write-Report ('Computer : ' + $cs.Manufacturer + ' / ' + $cs.Model) }
if ($os) { Write-Report ('Windows  : ' + $os.Caption + ' build ' + $os.BuildNumber + ' | last boot ' + $os.LastBootUpTime + ' | uptime ' + ((Get-Date) - $os.LastBootUpTime).ToString('d\.hh\:mm\:ss')) }
if ($bios) { Write-Report ('BIOS     : ' + $bios.Manufacturer + ' | ' + $bios.SMBIOSBIOSVersion + ' | release ' + ([datetime]$bios.ReleaseDate).ToString('yyyy-MM-dd')) }
if ($bb) { Write-Report ('Board    : ' + $bb.Manufacturer + ' ' + $bb.Product + ' rev ' + $bb.Version) }
Write-Report 'BIOS check: current Morefine BIOS is dated 2026-09-14 (GPT.4xx.NPB020.V107.P8C1M0C15.02.Morefine). Check Morefine support for a newer BIOS/EC; if newer, download and flash per their instructions. In BIOS set defaults and look for PCIe ASPM / power-saving options for M.2/NVMe and disable them.'

# --- Storage inventory ------------------------------------------------------------------------
Write-Section '2. STORAGE DEVICES / FIRMWARE / HEALTH'
Write-Report 'Win32_DiskDrive:'
try {
    Write-Table (Get-CimInstance Win32_DiskDrive -ErrorAction Stop | Select-Object Index, Model, FirmwareRevision, InterfaceType, @{n = 'SizeGB'; e = { [math]::Round($_.Size / 1GB, 1) } }, Status, PNPDeviceID)
} catch { Write-Report ('Win32_DiskDrive failed: ' + $_.Exception.Message) }

Write-Report ''
Write-Report 'Get-PhysicalDisk:'
try {
    Write-Table (Get-PhysicalDisk -ErrorAction Stop | Select-Object DeviceId, FriendlyName, SerialNumber, MediaType, BusType, HealthStatus, OperationalStatus, @{n = 'SizeGB'; e = { [math]::Round($_.Size / 1GB, 1) } })
} catch { Write-Report ('Get-PhysicalDisk failed: ' + $_.Exception.Message) }

Write-Report ''
Write-Report 'Firmware information (Get-StorageFirmwareInformation):'
try {
    $rows = @()
    foreach ($d in @(Get-PhysicalDisk -ErrorAction Stop)) {
        try {
            $fw = $d | Get-StorageFirmwareInformation -ErrorAction Stop
            $rows += [pscustomobject]@{
                Disk = $d.FriendlyName
                FirmwareInDevice = $fw.FirmwareVersionInDevice
                FirmwareOnDisk = $fw.FirmwareVersionOnDisk
                UpdateSupported = $fw.IsFirmwareUpdateSupported
                UpdateEnabled = $fw.IsFirmwareUpdateEnabled
            }
        } catch {
            $rows += [pscustomobject]@{ Disk = $d.FriendlyName; FirmwareInDevice = ('ERROR: ' + $_.Exception.Message); FirmwareOnDisk = ''; UpdateSupported = ''; UpdateEnabled = '' }
        }
    }
    Write-Table $rows
} catch { Write-Report ('Drive list failed: ' + $_.Exception.Message) }

Write-Report ''
Write-Report 'Storage reliability counters:'
try {
    $rows = @()
    foreach ($d in @(Get-PhysicalDisk -ErrorAction Stop)) {
        try {
            $c = $d | Get-StorageReliabilityCounter -ErrorAction Stop
            $rows += [pscustomobject]@{
                Disk = $d.FriendlyName; TempC = $c.Temperature; TempMaxC = $c.TemperatureMax
                PowerOnHours = $c.PowerOnHours; Wear = $c.Wear
                ReadErrors = $c.ReadErrorsTotal; ReadUncorrected = $c.ReadErrorsUncorrected
                WriteErrors = $c.WriteErrorsTotal; WriteUncorrected = $c.WriteErrorsUncorrected
                StartStops = $c.StartStopCycleCount
            }
        } catch {
            $rows += [pscustomobject]@{ Disk = $d.FriendlyName; TempC = ('unavailable: ' + $_.Exception.Message); TempMaxC = ''; PowerOnHours = ''; Wear = ''; ReadErrors = ''; ReadUncorrected = ''; WriteErrors = ''; WriteUncorrected = ''; StartStops = '' }
        }
    }
    Write-Table $rows
} catch { Write-Report ('Reliability counters failed: ' + $_.Exception.Message) }

Write-Report ''
Write-Report 'Volumes:'
try {
    Write-Table (Get-Volume -ErrorAction Stop | Where-Object { $_.DriveLetter } | Select-Object DriveLetter, FileSystemLabel, FileSystem, HealthStatus, @{n = 'SizeGB'; e = { [math]::Round($_.Size / 1GB, 1) } }, @{n = 'FreeGB'; e = { [math]::Round($_.SizeRemaining / 1GB, 1) } })
} catch { Write-Report ('Get-Volume failed: ' + $_.Exception.Message) }

# --- NVMe controller / PCIe link --------------------------------------------------------------
Write-Section '3. NVMe CONTROLLER / PCIe LINK'
try {
    $pci = @(Get-PnpDevice -Class SCSIAdapter -PresentOnly -ErrorAction Stop | Where-Object { $_.InstanceId -like 'PCI\*' })
    if ($pci.Count -eq 0) { Write-Report '(no PCI SCSIAdapter / NVMe controller found)' }
    $rows = @()
    foreach ($p in $pci) {
        $vals = [ordered]@{ Device = $p.FriendlyName; InstanceId = $p.InstanceId; Status = $p.Status }
        foreach ($key in 'DEVPKEY_PciDevice_CurrentLinkSpeed', 'DEVPKEY_PciDevice_MaxLinkSpeed') {
            $short = $key -replace 'DEVPKEY_PciDevice_', ''
            try { $v = (Get-PnpDeviceProperty -InstanceId $p.InstanceId -KeyName $key -ErrorAction Stop).Data; $vals[$short] = (Get-LinkSpeedLabel $v) + ' [' + $v + ']' } catch { $vals[$short] = 'n/a' }
        }
        foreach ($key in 'DEVPKEY_PciDevice_CurrentLinkWidth', 'DEVPKEY_PciDevice_MaxLinkWidth') {
            $short = $key -replace 'DEVPKEY_PciDevice_', ''
            try { $v = (Get-PnpDeviceProperty -InstanceId $p.InstanceId -KeyName $key -ErrorAction Stop).Data; $vals[$short] = 'x' + $v + ' [' + $v + ']' } catch { $vals[$short] = 'n/a' }
        }
        $rows += [pscustomobject]$vals
    }
    Write-Table $rows 260
} catch { Write-Report ('PCIe link query failed: ' + $_.Exception.Message) }
Write-Report ''
Write-Report 'Storage-class signed drivers:'
try {
    Write-Table (Get-CimInstance Win32_PnPSignedDriver -ErrorAction Stop | Where-Object { $_.DeviceClass -in @('SCSIAdapter', 'HDC') } | Select-Object DeviceName, DriverProviderName, DriverVersion, @{n = 'DriverDate'; e = { if ($_.DriverDate) { ([datetime]$_.DriverDate).ToString('yyyy-MM-dd') } else { '' } }}, InfName | Sort-Object DeviceName)
} catch { Write-Report ('Driver query failed: ' + $_.Exception.Message) }

# --- Power / ASPM -----------------------------------------------------------------------------
Write-Section '4. POWER SETTINGS (PCIe ASPM / disk timeout)'
$pcfgScheme = (& powercfg.exe /getactivescheme 2>&1 | Out-String).Trim()
Write-Report $pcfgScheme
function Get-AsPMState {
    $out = (& powercfg.exe /q SCHEME_CURRENT SUB_PCIEXPRESS ASPM 2>&1 | Out-String)
    $ac = $null; $dc = $null
    if ($out -match 'Current AC Power Setting Index:\s*0x([0-9a-fA-F]+)') { $ac = [Convert]::ToInt32($Matches[1], 16) }
    if ($out -match 'Current DC Power Setting Index:\s*0x([0-9a-fA-F]+)') { $dc = [Convert]::ToInt32($Matches[1], 16) }
    return @{ Ac = $ac; Dc = $dc; Raw = $out }
}
function Get-AsPMLabel { param($v) switch ($v) { 0 { 'Off' } 1 { 'Moderate power savings' } 2 { 'Maximum power savings' } default { 'unknown' } } }
$aspm = Get-AsPMState
Write-Report ''
Write-Report 'PCI Express Link State Power Management (ASPM) - current power plan:'
Write-Report ('  AC: ' + [string]$aspm.Ac + ' (' + (Get-AsPMLabel $aspm.Ac) + ')')
Write-Report ('  DC: ' + [string]$aspm.Dc + ' (' + (Get-AsPMLabel $aspm.Dc) + ')')
Write-Report $aspm.Raw.TrimEnd()
Write-Report ''
Write-Report 'Disk idle power setting:'
try {
    $diskOut = (& powercfg.exe /q SCHEME_CURRENT SUB_DISK DISKIDLE 2>&1 | Out-String).Trim()
    Write-Report $diskOut
} catch { Write-Report '  (could not query SUB_DISK DISKIDLE)' }

if (($aspm.Ac -ne 0 -or $aspm.Dc -ne 0) -and -not $NoPrompt -and $script:Admin) {
    Write-Host ''
    Write-Host 'PCI Express ASPM is currently ON (moderate/maximum power savings).'
    $ans = Read-Host 'Set PCIe Link State Power Management (ASPM) to Off for the current power plan (AC and DC) now? [Y/N]'
    if ($ans -match '^[Yy]') {
        $a1 = (& powercfg.exe /setacvalueindex SCHEME_CURRENT SUB_PCIEXPRESS ASPM 0 2>&1 | Out-String).Trim()
        $a2 = (& powercfg.exe /setdcvalueindex SCHEME_CURRENT SUB_PCIEXPRESS ASPM 0 2>&1 | Out-String).Trim()
        $a3 = (& powercfg.exe /setactive SCHEME_CURRENT 2>&1 | Out-String).Trim()
        $new = Get-AsPMState
        Write-Report ''
        Write-Report 'ASPM CHANGE APPLIED (owner approved in console): set AC and DC ASPM = 0 (Off).'
        Write-Report ('  after: AC=' + [string]$new.Ac + ' (' + (Get-AsPMLabel $new.Ac) + '), DC=' + [string]$new.Dc + ' (' + (Get-AsPMLabel $new.Dc) + ')')
        if ($a1 -or $a2 -or $a3) { Write-Report ('  cmd output: ' + (($a1, $a2, $a3 | Where-Object { $_ }) -join ' | ')) }
        Write-Host ('ASPM set to Off (after: AC=' + $new.Ac + ', DC=' + $new.Dc + ').')
        Write-Report 'To revert later: powercfg /setacvalueindex SCHEME_CURRENT SUB_PCIEXPRESS ASPM 1 ; powercfg /setdcvalueindex SCHEME_CURRENT SUB_PCIEXPRESS ASPM 1 ; powercfg /setactive SCHEME_CURRENT'
    } else {
        Write-Report 'ASPM change: declined by owner (no change made).'
    }
} elseif ($aspm.Ac -eq 0 -and $aspm.Dc -eq 0) {
    Write-Report 'ASPM is already Off for AC and DC; no change needed.'
} elseif (-not $script:Admin) {
    Write-Report 'ASPM change skipped: not running as administrator.'
} elseif ($NoPrompt) {
    Write-Report 'ASPM change skipped: NoPrompt switch used.'
}

# --- Crash / reset history --------------------------------------------------------------------
Write-Section '5. CURRENT RESET / CRASH COUNTS (System log)'
Write-Report 'stornvme Event 129 resets ("Reset to device, \Device\RaidPort0, was issued."):'
try {
    $st = @(Get-WinEvent -FilterHashtable @{ LogName = 'System'; ProviderName = 'stornvme'; Id = 129 } -ErrorAction SilentlyContinue | Sort-Object TimeCreated)
    Write-Report ('  total: ' + $st.Count)
    $now = Get-Date
    Write-Report ('  last 24h: ' + @($st | Where-Object { $_.TimeCreated -gt $now.AddHours(-24) }).Count + ' | last 7d: ' + @($st | Where-Object { $_.TimeCreated -gt $now.AddDays(-7) }).Count)
    foreach ($e in @($st | Select-Object -Last 10)) { Write-Report ('  ' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss')) }
} catch { Write-Report ('  query failed: ' + $_.Exception.Message) }
Write-Report ''
Write-Report 'BugCheck 1001 events (last 90 days):'
try {
    $bc = @(Get-WinEvent -FilterHashtable @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-WER-SystemErrorReporting'; Id = 1001; StartTime = (Get-Date).AddDays(-90) } -ErrorAction SilentlyContinue | Sort-Object TimeCreated)
    Write-Report ('  count: ' + $bc.Count)
    foreach ($e in $bc) { Write-Report ('  ' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + ' | ' + (($e.Message -replace '\r?\n', ' ') -replace '\s+', ' ')) }
} catch { Write-Report ('  query failed: ' + $_.Exception.Message) }
Write-Report ''
Write-Report 'Minidump files:'
try {
    $md = @(Get-ChildItem -LiteralPath (Join-Path $env:SystemRoot 'Minidump') -Filter '*.dmp' -File -ErrorAction Stop | Sort-Object LastWriteTime -Descending)
    Write-Table ($md | Select-Object Name, @{n = 'SizeKB'; e = { [math]::Round($_.Length / 1KB, 1) } }, LastWriteTime)
} catch { Write-Report ('  unavailable: ' + $_.Exception.Message) }

# --- Manual steps reminder --------------------------------------------------------------------
Write-Section '6. MANUAL STEPS NOT DONE BY THIS SCRIPT'
Write-Report '1) Reseat the NX-2TB 2280 NVMe drive (power off, unplug, ESD safe, remove/reinsert, screw down) and/or swap M.2 slots to test slot vs drive.'
Write-Report '2) Check Morefine support for BIOS newer than 2026-09-14 and NX-2TB/NVMe firmware; flash/update if available. Load BIOS defaults and disable PCIe/NVMe ASPM or power saving options in BIOS.'
Write-Report '3) After each change, reboot, use the PC, then re-run this script (or check Event 129). If resets continue, do the Step 3 isolation test (see Z:\step-3).'
Write-Report ''
Write-Report ('Report saved: ' + $script:ReportPath)
Write-Host ''
Write-Host ('Report saved: ' + $script:ReportPath)
