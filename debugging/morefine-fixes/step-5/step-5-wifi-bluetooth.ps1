<#
.SYNOPSIS
  Step 5 helper for the Morefine M900: diagnose the missing MediaTek Wi-Fi / Bluetooth drivers and
  optionally install a driver package from a folder you provide.

.DESCRIPTION
  Read-only diagnosis by default:
    - lists problem devices (including PCI\VEN_14C3&DEV_0717 Wi-Fi and USB\VID_0E8D&PID_0717 Bluetooth)
      with hardware IDs, status/problem code and current driver info
    - lists network adapters and Bluetooth devices
    - searches the Windows driver store (pnputil /enum-drivers) for MediaTek/MTK/WLAN/Bluetooth entries
    - writes Step-5-driver-report-*.txt next to the script
  Optional: if you downloaded and extracted a driver package, the script prompts for the folder
  path and installs every .inf with pnputil /add-driver <inf> /install, then rescans devices and
  re-checks problem devices. Press Enter to skip installation.

.PARAMETER OutputDirectory
  Folder for the report. Defaults to the script's folder.

.PARAMETER NoPrompt
  Skip the interactive driver-folder prompt (testing / read-only use).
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
$script:ReportPath = Join-Path $OutputDirectory ('Step-5-driver-report-' + $stamp + '.txt')
$script:Admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

function Write-Report { param([string]$Text = '') Add-Content -LiteralPath $script:ReportPath -Value $Text -Encoding UTF8 }
function Write-Table {
    param($Items, [int]$Width = 240)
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
function Get-DeviceVal {
    param([string]$InstanceId, [string]$Key)
    try {
        $p = Get-PnpDeviceProperty -InstanceId $InstanceId -KeyName $Key -ErrorAction Stop
        if ($null -ne $p.Data) { return (($p.Data | ForEach-Object { [string]$_ }) -join '; ') }
        return ''
    } catch { return '' }
}
function Get-ProblemDevices {
    param([switch]$IncludeRelated)
    $q = Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object {
        $_.Status -ne 'OK' -or ($null -ne $_.Problem -and $_.Problem -ne 0) -or
        ($IncludeRelated -and ($_.InstanceId -like '*VEN_14C3*' -or $_.InstanceId -like '*VID_0E8D*' -or $_.FriendlyName -match 'MediaTek|Bluetooth|Network Controller'))
    }
    return @($q | Sort-Object Class, FriendlyName)
}
function Write-DeviceDetails {
    param($Devices)
    if (@($Devices).Count -eq 0) { Write-Report '(none)'; return }
    foreach ($d in $Devices) {
        Write-Report ('- ' + $d.Class + ' | ' + $d.FriendlyName + ' | Status=' + $d.Status + ' | Problem=' + $d.Problem)
        Write-Report ('    InstanceId : ' + $d.InstanceId)
        $hw = Get-DeviceVal $d.InstanceId 'DEVPKEY_Device_HardwareIds'
        if ($hw) { Write-Report ('    HardwareIds: ' + $hw) }
        $compat = Get-DeviceVal $d.InstanceId 'DEVPKEY_Device_CompatibleIds'
        if ($compat) { Write-Report ('    Compatible : ' + $compat) }
        $drv = Get-DeviceVal $d.InstanceId 'DEVPKEY_Device_DriverVersion'
        $ddate = Get-DeviceVal $d.InstanceId 'DEVPKEY_Device_DriverDate'
        $dprov = Get-DeviceVal $d.InstanceId 'DEVPKEY_Device_DriverProvider'
        $dinf = Get-DeviceVal $d.InstanceId 'DEVPKEY_Device_DriverInfPath'
        if ($drv -or $dprov -or $dinf) { Write-Report ('    Driver     : version=' + $drv + ' date=' + $ddate + ' provider=' + $dprov + ' inf=' + $dinf) }
    }
}

Write-Host 'Step 5 - Morefine Wi-Fi / Bluetooth (MediaTek) driver diagnostic'
Write-Host ('Report: ' + $script:ReportPath)
Write-Host ('Running as administrator: ' + $script:Admin)

Write-Report 'STEP 5 - Morefine M900 MediaTek Wi-Fi / Bluetooth driver check'
Write-Report ('Generated        : ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz'))
Write-Report ('Computer / User  : ' + $env:COMPUTERNAME + ' / ' + $env:USERNAME)
Write-Report ('Running as admin : ' + $script:Admin)
$os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
$cs = Get-CimInstance Win32_ComputerSystem -ErrorAction SilentlyContinue
if ($os) { Write-Report ('Windows          : ' + $os.Caption + ' build ' + $os.BuildNumber) }
if ($cs) { Write-Report ('Model            : ' + $cs.Manufacturer + ' / ' + $cs.Model) }
if (-not $script:Admin) { Write-Report 'WARNING: run as administrator (via the .bat) for driver installation and complete PnP details.' }

# --- Problem / MediaTek devices ----------------------------------------------------------------
Write-Section '1. PROBLEM / WIFI / BLUETOOTH DEVICES'
Write-Report 'Problem devices and MediaTek/Bluetooth/Network Controller entries:'
try {
    $devices = Get-ProblemDevices -IncludeRelated
    Write-DeviceDetails $devices
} catch { Write-Report ('Device query failed: ' + $_.Exception.Message) }

Write-Section '2. CURRENT NETWORK ADAPTERS AND BLUETOOTH DEVICES'
Write-Report 'Get-NetAdapter:'
try {
    Write-Table (Get-NetAdapter -ErrorAction Stop | Select-Object Name, InterfaceDescription, Status, LinkSpeed, MediaType, @{n = 'DriverVersion'; e = { $_.DriverVersionString } }, @{n = 'DriverProvider'; e = { $_.DriverProvider } })
} catch { Write-Report ('Get-NetAdapter failed: ' + $_.Exception.Message) }
Write-Report ''
Write-Report 'Bluetooth class devices:'
try {
    $bt = @(Get-PnpDevice -Class Bluetooth -PresentOnly -ErrorAction Stop)
    if ($bt.Count -eq 0) { Write-Report '(none present)' }
    foreach ($d in $bt) {
        $drv = Get-DeviceVal $d.InstanceId 'DEVPKEY_Device_DriverVersion'
        $prov = Get-DeviceVal $d.InstanceId 'DEVPKEY_Device_DriverProvider'
        Write-Report ('- ' + $d.FriendlyName + ' | Status=' + $d.Status + ' | Problem=' + $d.Problem + ' | InstanceId=' + $d.InstanceId + ' | driver=' + $drv + ' | provider=' + $prov)
    }
} catch { Write-Report ('Bluetooth query failed: ' + $_.Exception.Message) }
Write-Report ''
Write-Report 'Device Manager note: PCI\VEN_14C3&DEV_0717 is the MediaTek Wi-Fi controller and USB\VID_0E8D&PID_0717 is the MediaTek Bluetooth controller on the M900; they need the Morefine/MediaTek Wi-Fi + Bluetooth driver package.'

Write-Section '3. DRIVER STORE MATCHES (MediaTek/MTK/WLAN/Bluetooth)'
try {
    $pn = (& pnputil.exe /enum-drivers 2>&1 | Out-String)
    $blocks = @($pn -split "`r?`n`r?`n" | Where-Object { $_ -match '(?i)mediatek|\bmtk\b|mt79|mtkwl|bluetooth|wireless|wlan' })
    Write-Report ('Driver store matches: ' + $blocks.Count)
    $i = 0
    foreach ($b in $blocks) {
        if ($i -ge 25) { Write-Report '  ... more matches omitted'; break }
        Write-Report '---'
        Write-Report $b.Trim()
        $i++
    }
} catch { Write-Report ('pnputil /enum-drivers failed: ' + $_.Exception.Message) }

# --- Optional install from folder -------------------------------------------------------------
Write-Section '4. OPTIONAL DRIVER INSTALL FROM EXTRACTED PACKAGE'
Write-Report 'How to get the driver: Morefine M900 support/download page (Wi-Fi + Bluetooth driver package), or Windows Update > Advanced options > Optional updates > Driver updates. Extract the package to a folder first.'
if (-not $NoPrompt -and $script:Admin) {
    Write-Host ''
    $folder = Read-Host 'Path to extracted driver folder containing .inf files (press Enter to skip install)'
    if (-not [string]::IsNullOrWhiteSpace($folder)) {
        $folder = $folder.Trim().Trim('"')
        Write-Report ('Owner supplied driver folder: ' + $folder)
        if (Test-Path -LiteralPath $folder) {
            $infs = @(Get-ChildItem -LiteralPath $folder -Filter '*.inf' -File -Recurse -ErrorAction SilentlyContinue)
            Write-Report ('INF files found: ' + $infs.Count)
            if ($infs.Count -eq 0) {
                Write-Report 'No .inf files found - nothing installed. Extract the driver package fully and retry.'
            } else {
                foreach ($inf in $infs) {
                    Write-Report ('INSTALLING: ' + $inf.FullName)
                    $out = (& pnputil.exe /add-driver $inf.FullName /install 2>&1 | Out-String).Trim()
                    Write-Report ('  exit=' + $LASTEXITCODE + ' | ' + ($out -replace '\r?\n', ' | '))
                }
                & pnputil.exe /scan-devices 2>&1 | Out-Null
                Start-Sleep -Seconds 5
                Write-Report 'After install + rescan, problem devices:'
                Write-DeviceDetails (Get-ProblemDevices)
            }
        } else {
            Write-Report 'Folder does not exist - nothing installed.'
        }
    } else {
        Write-Report 'No driver folder entered - skipped installation.'
    }
} elseif ($NoPrompt) {
    Write-Report 'NoPrompt switch used - skipped installation prompt.'
} else {
    Write-Report 'Not running as administrator - skipped installation prompt. Re-run via Fix-Step-5-WiFi-Bluetooth.bat (accept UAC).'
}

Write-Section '5. NEXT STEPS'
Write-Report '1) Get the Morefine M900 Wi-Fi/Bluetooth driver package (both Wi-Fi and Bluetooth), extract it to a folder (e.g., C:\Drivers\M900-WiFi-BT), then run Fix-Step-5-WiFi-Bluetooth.bat again and paste that folder path when prompted.'
Write-Report '2) Or try Windows Update > Advanced options > Optional updates > Driver updates (if MediaTek/Morefine entries appear).'
Write-Report '3) Reboot and check Device Manager: no yellow-marked Network Controller / Bluetooth device; Get-NetAdapter should show Wi-Fi; Bluetooth should pair.'
Write-Report '4) If Device Manager still shows problem code 28/43, report the hardware IDs and driver report back to Chief.'
Write-Report ''
Write-Report ('Report saved: ' + $script:ReportPath)
Write-Host ''
Write-Host ('Report saved: ' + $script:ReportPath)
