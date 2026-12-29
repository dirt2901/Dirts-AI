# NIAH read-only Windows system probe.
# Prints one JSON object with the facts niah.py uses to build findings.
# Nothing here changes system state: no registry writes, no service changes,
# no file deletion, no network uploads.
$ErrorActionPreference = 'SilentlyContinue'
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}

$out = [ordered]@{}

# Operating system and memory
try {
    $os = Get-CimInstance Win32_OperatingSystem
    if ($os) {
        $lastBoot = $null
        try { $lastBoot = ([datetime]$os.LastBootUpTime).ToUniversalTime().ToString('o') } catch {}
        $out.os = [ordered]@{
            caption      = [string]$os.Caption
            version      = [string]$os.Version
            build        = [string]$os.BuildNumber
            hostname     = [string]$os.CSName
            last_boot    = $lastBoot
            total_mem_gb = [math]::Round(([double]$os.TotalVisibleMemorySize / 1MB), 2)
            free_mem_gb  = [math]::Round(([double]$os.FreePhysicalMemory / 1MB), 2)
        }
    }
} catch {}

# Pending reboot flags
try {
    $reboot = [ordered]@{
        cbs_reboot_pending            = [bool](Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending')
        windows_update_reboot_required = [bool](Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired')
        pending_file_rename           = $false
    }
    $pfro = (Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager' -Name PendingFileRenameOperations -ErrorAction SilentlyContinue).PendingFileRenameOperations
    if ($pfro) { $reboot.pending_file_rename = $true }
    $out.pending_reboot = $reboot
} catch {}

# Physical disks
try {
    $disks = @(Get-PhysicalDisk | ForEach-Object {
        [ordered]@{
            name        = [string]$_.FriendlyName
            media       = [string]$_.MediaType
            health      = [string]$_.HealthStatus
            operational = (@($_.OperationalStatus | ForEach-Object { [string]$_ }) -join ',')
            size_gb     = [math]::Round(([double]$_.Size / 1GB), 1)
            firmware    = [string]$_.FirmwareVersion
        }
    })
    $out.disks = $disks
} catch {}

# Fixed volumes
try {
    $vols = @(Get-Volume | Where-Object { $_.DriveType -eq 'Fixed' -and $_.DriveLetter } | ForEach-Object {
        [ordered]@{
            letter    = ([string]$_.DriveLetter) + ':'
            label     = [string]$_.FileSystemLabel
            fs        = [string]$_.FileSystemType
            health    = [string]$_.HealthStatus
            size_gb   = if ($_.Size) { [math]::Round(([double]$_.Size / 1GB), 1) } else { 0 }
            free_gb   = if ($_.SizeRemaining) { [math]::Round(([double]$_.SizeRemaining / 1GB), 1) } else { 0 }
        }
    })
    $out.volumes = $vols
} catch {}

# Problem devices (Device Manager error codes)
try {
    $devs = @(Get-CimInstance Win32_PnPEntity |
        Where-Object { $_.ConfigManagerErrorCode -ne 0 } |
        Select-Object -First 50 |
        ForEach-Object {
            [ordered]@{
                name       = [string]$_.Name
                device_id  = [string]$_.DeviceID
                error_code = [int]$_.ConfigManagerErrorCode
                status     = [string]$_.Status
            }
        })
    $out.problem_devices = $devs
} catch {}

# Automatic services that are not running
try {
    $svcs = @(Get-CimInstance Win32_Service |
        Where-Object { $_.StartMode -eq 'Auto' -and $_.State -ne 'Running' } |
        Sort-Object Name |
        Select-Object -First 50 |
        ForEach-Object {
            [ordered]@{
                name      = [string]$_.Name
                display   = [string]$_.DisplayName
                state     = [string]$_.State
                exit_code = [int]$_.ExitCode
            }
        })
    $out.stopped_services = $svcs
} catch {}

# Windows Time service
try {
    $wt = Get-CimInstance Win32_Service -Filter "Name='W32Time'"
    if ($wt) {
        $out.time_service = [ordered]@{
            name       = [string]$wt.Name
            state      = [string]$wt.State
            start_mode = [string]$wt.StartMode
        }
    }
} catch {}

# Recent critical/error events in the System log (last 7 days, capped)
try {
    $ev = @(Get-WinEvent -FilterHashtable @{ LogName = 'System'; Level = 1, 2; StartTime = (Get-Date).AddDays(-7) } -MaxEvents 300 -ErrorAction SilentlyContinue)
    $groups = @($ev | Group-Object -Property ProviderName, Id | Sort-Object Count -Descending | Select-Object -First 8 | ForEach-Object {
        $first = $_.Group[0]
        $msg = [string]$first.Message
        if ($msg.Length -gt 220) { $msg = $msg.Substring(0, 220) }
        $msg = ($msg -replace "\r?\n", ' ').Trim()
        [ordered]@{
            provider = [string]$first.ProviderName
            id       = [int]$first.Id
            count    = [int]$_.Count
            level    = [string]$first.LevelDisplayName
            message  = $msg
        }
    })
    $out.events = [ordered]@{ count = $ev.Count; top = $groups }
} catch {}

# Microsoft Defender status (if available)
try {
    if (Get-Command Get-MpComputerStatus -ErrorAction SilentlyContinue) {
        $d = Get-MpComputerStatus
        if ($d) {
            $out.defender = [ordered]@{
                antivirus_enabled          = [bool]$d.AntivirusEnabled
                realtime_protection_enabled = [bool]$d.RealTimeProtectionEnabled
                signature_age_days         = $d.AntivirusSignatureAge
                quick_scan_age_days        = $d.QuickScanAge
            }
        }
    }
} catch {}

# Latest installed hotfix (informational)
try {
    $hf = Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 1
    if ($hf) {
        $installed = $null
        try { $installed = ([datetime]$hf.InstalledOn).ToString('yyyy-MM-dd') } catch {}
        $out.latest_hotfix = [ordered]@{
            id         = [string]$hf.HotFixID
            installed  = $installed
            description = [string]$hf.Description
        }
    }
} catch {}

# Active network adapters (informational)
try {
    $out.adapters = @(Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | ForEach-Object {
        [ordered]@{
            name        = [string]$_.Name
            description = [string]$_.InterfaceDescription
            status      = [string]$_.Status
            link_speed  = [string]$_.LinkSpeed
        }
    })
} catch {}

try { $out | ConvertTo-Json -Depth 8 -Compress } catch { '{}' }
