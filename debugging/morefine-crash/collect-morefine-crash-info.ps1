<#
.SYNOPSIS
  Read-only Windows 11 crash diagnostic collector for a mini PC (Morefine, Ryzen AI 365, 96 GB RAM)
  that crashes with DPC_WATCHDOG_VIOLATION (0x133).

.DESCRIPTION
  Collects system/BIOS/driver/crash/event data and writes it to a single .txt report in the output
  directory (default: the folder this script is in). It also tries to copy the newest 3 minidumps
  (C:\Windows\Minidump\*.dmp) into a "Morefine-minidumps" subfolder next to the report.

  Read-only: it does not change drivers, services, registry, power settings or event logs. The only
  files it writes are the report .txt and the optional copied minidump files in the output folder.
  Run as administrator for full dump listing/copying and storage reliability counters; without
  admin it still collects most data and marks what it could not read.

.PARAMETER OutputDirectory
  Folder for the report file and optional minidump copies. Defaults to the script's folder.

.EXAMPLE
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\collect-morefine-crash-info.ps1
#>
[CmdletBinding()]
param(
    [string]$OutputDirectory
)

$ErrorActionPreference = 'Continue'
$ProgressPreference = 'SilentlyContinue'

if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    if ($PSScriptRoot) { $OutputDirectory = $PSScriptRoot } else { $OutputDirectory = (Get-Location).Path }
}
if (-not (Test-Path -LiteralPath $OutputDirectory)) {
    New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
}
$OutputDirectory = (Resolve-Path -LiteralPath $OutputDirectory).Path
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$script:ReportPath = Join-Path $OutputDirectory ('Morefine-crash-report-' + $stamp + '.txt')
$script:Admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
$script:WindowStart = (Get-Date).AddDays(-90)
$script:Window30 = (Get-Date).AddDays(-30)
$script:Window14 = (Get-Date).AddDays(-14)
$script:AllDrivers = @()

function Write-Report {
    param([string]$Text = '')
    Add-Content -LiteralPath $script:ReportPath -Value $Text -Encoding UTF8
}
function Write-Block {
    param([string]$Text)
    if ([string]::IsNullOrWhiteSpace($Text)) { Write-Report '(none)'; return }
    Write-Report $Text.TrimEnd()
}
function Write-Table {
    param($Items, [int]$Width = 240)
    if ($null -eq $Items) { Write-Report '(none)'; return }
    $arr = @($Items)
    if ($arr.Count -eq 0) { Write-Report '(none)'; return }
    $text = ($arr | Format-Table -AutoSize | Out-String -Width $Width).TrimEnd()
    if ([string]::IsNullOrWhiteSpace($text)) { Write-Report '(none)' } else { Write-Report $text }
}
function Write-Section {
    param([string]$Title)
    Write-Host ('  collecting: ' + $Title)
    Write-Report ''
    Write-Report ('=' * 78)
    Write-Report ('== ' + $Title)
    Write-Report ('=' * 78)
}
function Invoke-Section {
    param([string]$Title, [scriptblock]$Body)
    Write-Section $Title
    $old = $ErrorActionPreference
    $ErrorActionPreference = 'Stop'
    try { & $Body }
    catch { Write-Report ('[ERROR collecting this section] ' + $_.Exception.Message) }
    finally { $ErrorActionPreference = $old }
}
function Shorten-Text {
    param([string]$Text, [int]$Max = 400)
    if ($null -eq $Text) { return '' }
    $one = ($Text -replace '\r?\n', ' ' -replace '\s+', ' ').Trim()
    if ($one.Length -gt $Max) { return $one.Substring(0, $Max) + ' ...' }
    return $one
}
function Get-CrashDumpLabel {
    param($Value)
    switch ([string]$Value) {
        '0' { return 'none' }
        '1' { return 'complete memory dump' }
        '2' { return 'kernel memory dump' }
        '3' { return 'small memory dump (256 KB)' }
        '7' { return 'automatic memory dump' }
        default { return 'unknown/unset' }
    }
}
function Get-SafeEvents {
    param([hashtable]$Filter, [int]$MaxEvents = 30)
    try {
        $f = @{}
        foreach ($k in $Filter.Keys) { $f[$k] = $Filter[$k] }
        $events = Get-WinEvent -FilterHashtable $f -MaxEvents $MaxEvents -ErrorAction Stop
        return @($events)
    } catch {
        return @()
    }
}
function Get-EventDataMap {
    param($EventRecord)
    $map = [ordered]@{}
    try {
        [xml]$xml = $EventRecord.ToXml()
        foreach ($d in $xml.Event.EventData.Data) {
            if ($null -ne $d.Name) { $map[[string]$d.Name] = [string]$d.'#text' }
        }
    } catch { }
    return $map
}
function Format-EventDataSummary {
    param($EventRecord, [string[]]$Names, [int]$MaxLen = 500)
    $map = Get-EventDataMap $EventRecord
    $parts = @()
    foreach ($n in $Names) {
        if ($map.Contains($n)) {
            $v = $map[$n]
            if ($n -eq 'BugcheckCode' -and $v -match '^\d+$') {
                $num = [uint64]$v
                $parts += ("BugcheckCode={0} (0x{1:X})" -f $v, $num)
            } elseif (-not [string]::IsNullOrWhiteSpace($v)) {
                $parts += ("{0}={1}" -f $n, $v)
            }
        }
    }
    $out = ($parts -join '; ')
    if ($out.Length -gt $MaxLen) { $out = $out.Substring(0, $MaxLen) + ' ...' }
    return $out
}
function Format-DriverDate {
    param($Value)
    if ($null -eq $Value) { return '' }
    try { if ($Value -is [datetime]) { return $Value.ToString('yyyy-MM-dd') } }
    catch { }
    try { return ([datetime]$Value).ToString('yyyy-MM-dd') } catch { return [string]$Value }
}
function Select-DriverRows {
    param($Drivers)
    @($Drivers) | Sort-Object DeviceClass, DeviceName | Select-Object DeviceClass, DeviceName,
        DriverProviderName, DriverVersion,
        @{n = 'DriverDate'; e = { Format-DriverDate $_.DriverDate } },
        InfName
}
function Get-InstalledApps {
    $paths = @(
        'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
    )
    $apps = @()
    foreach ($p in $paths) {
        try {
            $keys = Get-ItemProperty -Path $p -ErrorAction SilentlyContinue
            foreach ($k in @($keys)) {
                if ($null -ne $k -and $k.DisplayName) {
                    $apps += [pscustomobject]@{
                        Name      = [string]$k.DisplayName
                        Version   = [string]$k.DisplayVersion
                        Publisher = [string]$k.Publisher
                        Installed = [string]$k.InstallDate
                    }
                }
            }
        } catch { }
    }
    return @($apps | Sort-Object Name, Version, Publisher -Unique)
}

# ---------------------------------------------------------------------------------------------
Write-Host 'Morefine crash diagnostic collector (read-only).'
Write-Host ('Report will be written to: ' + $script:ReportPath)
Write-Host ('Running as administrator: ' + $script:Admin)
Write-Host 'This can take about a minute...'

Write-Report 'Morefine mini PC - Windows 11 crash diagnostic report (read-only collector)'
Write-Report ('Generated        : ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz'))
Write-Report ('Computer / User  : ' + $env:COMPUTERNAME + ' / ' + $env:USERNAME)
Write-Report ('Running as admin : ' + $script:Admin)
Write-Report 'Collection scope : System, BIOS, CPU, RAM, GPU, storage, network, drivers, crash/dump settings,'
Write-Report '                   event logs (last 90 days for BugCheck/Kernel-Power-41), power/sleep, installed software.'
Write-Report 'Privacy note     : local machine/event/driver details. Review before sharing outside your own machine.'

Write-Host '  reading driver inventory...'
try { $script:AllDrivers = @(Get-CimInstance Win32_PnPSignedDriver -ErrorAction Stop) }
catch { Write-Host ('  warning: driver inventory query failed: ' + $_.Exception.Message) }

# ---------------------------------------------------------------------------------------------
Invoke-Section 'AT A GLANCE (quick summary)' {
    $os = Get-CimInstance Win32_OperatingSystem
    $cs = Get-CimInstance Win32_ComputerSystem
    $bios = Get-CimInstance Win32_BIOS
    $bb = Get-CimInstance Win32_BaseBoard
    $cpu = @(Get-CimInstance Win32_Processor | Select-Object -First 1)
    $mem = @(Get-CimInstance Win32_PhysicalMemory)
    $gpu = @(Get-CimInstance Win32_VideoController)
    $cc = Get-ItemProperty -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl' -ErrorAction SilentlyContinue

    $bugchecks = @(Get-SafeEvents @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-WER-SystemErrorReporting'; Id = 1001; StartTime = $script:WindowStart } 30)
    if ($bugchecks.Count -eq 0) {
        $alt = @(Get-SafeEvents @{ LogName = 'System'; Id = 1001; StartTime = $script:WindowStart } 60)
        $bugchecks = @($alt | Where-Object { $_.ProviderName -match 'SystemErrorReporting|BugCheck' -or $_.Message -match 'bugcheck' })
    }
    $kp41 = @(Get-SafeEvents @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-Kernel-Power'; Id = 41; StartTime = $script:WindowStart } 30)

    $memInfo = @($mem | ForEach-Object {
        '{0} GB @ configured {1} MT/s (rated {2} MT/s)' -f [math]::Round($_.Capacity / 1GB, 0), $_.ConfiguredClockSpeed, $_.Speed
    }) -join '; '
    Write-Report ('Windows          : ' + $os.Caption + ' | version ' + $os.Version + ' | build ' + $os.BuildNumber + ' | arch ' + $os.OSArchitecture)
    Write-Report ('Manufacturer     : ' + $cs.Manufacturer + ' / ' + $cs.Model + ' (family: ' + $cs.SystemFamily + ')')
    Write-Report ('BIOS             : ' + $bios.Manufacturer + ' ' + $bios.SMBIOSBIOSVersion + ' | ' + (Format-DriverDate $bios.ReleaseDate))
    Write-Report ('Board            : ' + $bb.Manufacturer + ' ' + $bb.Product + ' rev ' + $bb.Version)
    Write-Report ('CPU              : ' + $cpu.Name + ' (' + $cpu.NumberOfCores + 'C/' + $cpu.NumberOfLogicalProcessors + 'T)')
    Write-Report ('RAM              : ' + [math]::Round($cs.TotalPhysicalMemory / 1GB, 1) + ' GB usable | ' + $memInfo)
    foreach ($g in $gpu) { Write-Report ('GPU              : ' + $g.Name + ' | driver ' + $g.DriverVersion + ' | ' + (Format-DriverDate $g.DriverDate)) }
    if ($cc) {
        Write-Report ('Crash dump       : CrashDumpEnabled=' + $cc.CrashDumpEnabled + ' (' + (Get-CrashDumpLabel $cc.CrashDumpEnabled) + ') | DumpFile=' + $cc.DumpFile + ' | MinidumpDir=' + $cc.MinidumpDir + ' | AutoReboot=' + $cc.AutoReboot)
    }
    Write-Report ('BugCheck 1001    : ' + $bugchecks.Count + ' event(s) in last 90 days')
    foreach ($bc in @($bugchecks | Sort-Object TimeCreated | Select-Object -Last 5)) {
        Write-Report ('  ' + $bc.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + ' | ' + (Shorten-Text $bc.Message 360))
    }
    Write-Report ('Kernel-Power 41  : ' + $kp41.Count + ' event(s) in last 90 days')
    foreach ($k in @($kp41 | Sort-Object TimeCreated | Select-Object -Last 5)) {
        $sum = Format-EventDataSummary $k @('BugcheckCode', 'BugcheckParameter1', 'BugcheckParameter2', 'BugcheckParameter3', 'BugcheckParameter4', 'SleepInProgress', 'PowerButtonTimestamp', 'BootAppStatus', 'ConnectedStandbyInProgress')
        Write-Report ('  ' + $k.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + ' | ' + $sum)
    }
}

# ---------------------------------------------------------------------------------------------
Invoke-Section '1. SYSTEM, BIOS, WINDOWS' {
    $os = Get-CimInstance Win32_OperatingSystem
    $cs = Get-CimInstance Win32_ComputerSystem
    $bios = Get-CimInstance Win32_BIOS
    $bb = Get-CimInstance Win32_BaseBoard
    $uptime = (Get-Date) - $os.LastBootUpTime
    Write-Report ('ComputerSystem   : ' + $cs.Manufacturer + ' | ' + $cs.Model + ' | family=' + $cs.SystemFamily + ' | SKU=' + $cs.SystemSKUNumber + ' | hypervisorPresent=' + $cs.HypervisorPresent + ' | automaticManagedPagefile=' + $cs.AutomaticManagedPagefile)
    Write-Report ('BIOS             : ' + $bios.Manufacturer + ' | version ' + $bios.SMBIOSBIOSVersion + ' | BIOS version ' + $bios.Version + ' | release ' + (Format-DriverDate $bios.ReleaseDate))
    Write-Report ('BaseBoard        : ' + $bb.Manufacturer + ' | ' + $bb.Product + ' | version ' + $bb.Version)
    Write-Report ('OS               : ' + $os.Caption + ' | version ' + $os.Version + ' | build ' + $os.BuildNumber + ' | ' + $os.OSArchitecture)
    Write-Report ('Install date     : ' + $os.InstallDate)
    Write-Report ('Last boot        : ' + $os.LastBootUpTime + ' | uptime ' + $uptime.ToString('d\.hh\:mm\:ss'))
    Write-Report ('Time zone        : ' + (Get-TimeZone).DisplayName + ' | culture ' + (Get-Culture).Name + ' | local time ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz'))
    try { Write-Report ('Secure Boot      : ' + (Confirm-SecureBootUEFI)) } catch { Write-Report ('Secure Boot      : unknown (' + $_.Exception.Message + ')') }
    try {
        $dg = Get-CimInstance -ClassName Win32_DeviceGuard -Namespace 'root\Microsoft\Windows\DeviceGuard' -ErrorAction Stop
        Write-Report ('VBS status       : ' + $dg.VirtualizationBasedSecurityStatus + ' | servicesRunning=' + (@($dg.SecurityServicesRunning) -join ',') + ' | codeIntegrityPolicyEnforced=' + $dg.CodeIntegrityPolicyEnforcementStatus)
    } catch { Write-Report ('VBS status       : unavailable (' + $_.Exception.Message + ')') }
}

Invoke-Section '2. CPU' {
    Write-Table (Get-CimInstance Win32_Processor | Select-Object Name, Manufacturer, Description, NumberOfCores, NumberOfLogicalProcessors, MaxClockSpeed, L2CacheSize, L3CacheSize, SocketDesignation, Status)
}

Invoke-Section '3. MEMORY (modules, slots, pagefile, usage)' {
    $mem = @(Get-CimInstance Win32_PhysicalMemory)
    Write-Table ($mem | Select-Object @{n = 'Slot'; e = { $_.DeviceLocator } }, @{n = 'Bank'; e = { $_.BankLabel } },
        @{n = 'CapacityGB'; e = { [math]::Round($_.Capacity / 1GB, 2) } }, Speed, ConfiguredClockSpeed, ConfiguredVoltage,
        Manufacturer, PartNumber, SMBIOSMemoryType, FormFactor)
    Write-Report ('Modules installed: ' + $mem.Count + ' | total: ' + [math]::Round((($mem | Measure-Object -Property Capacity -Sum).Sum) / 1GB, 2) + ' GB')
    Write-Report '(ConfiguredClockSpeed is what the BIOS actually trained them at; Speed is the module rated speed.)'
    $arr = Get-CimInstance Win32_PhysicalMemoryArray -ErrorAction SilentlyContinue
    if ($arr) { Write-Table ($arr | Select-Object MemoryDevices, @{n = 'MaxCapacityGB'; e = { [math]::Round($_.MaxCapacity / 1024 / 1024, 1) } }, Use) }
    $os = Get-CimInstance Win32_OperatingSystem
    Write-Report ('OS memory        : total visible ' + [math]::Round($os.TotalVisibleMemorySize / 1MB, 2) + ' GB | free ' + [math]::Round($os.FreePhysicalMemory / 1MB, 2) + ' GB')
    Write-Report ('Pagefile managed : ' + (Get-CimInstance Win32_ComputerSystem).AutomaticManagedPagefile)
    $pf = @(Get-CimInstance Win32_PageFileUsage -ErrorAction SilentlyContinue)
    if ($pf.Count -gt 0) { Write-Table ($pf | Select-Object Name, AllocatedBaseSize, CurrentUsage, PeakUsage, TempPageFile) }
    $pfs = @(Get-CimInstance Win32_PageFileSetting -ErrorAction SilentlyContinue)
    if ($pfs.Count -gt 0) { Write-Table ($pfs | Select-Object Name, InitialSize, MaximumSize, SettingID) }
    Write-Report 'Note: no memory test is run by this script. Run MemTest86 separately if memory is suspected.'
}

Invoke-Section '4. GPU / DISPLAY' {
    try {
        Write-Table (Get-CimInstance Win32_VideoController | Select-Object Name, VideoProcessor, DriverVersion, @{n = 'DriverDate'; e = { Format-DriverDate $_.DriverDate } }, Status, PNPDeviceID)
    } catch { Write-Report ('Win32_VideoController failed: ' + $_.Exception.Message) }
    try {
        $vid = @(Get-CimInstance Win32_VideoController -ErrorAction Stop | Select-Object -First 2)
        foreach ($v in $vid) {
            Write-Report ('Display mode     : ' + $v.Name + ' -> ' + $v.CurrentHorizontalResolution + 'x' + $v.CurrentVerticalResolution + ' @ ' + $v.CurrentRefreshRate + ' Hz')
        }
    } catch { }
    Write-Report 'Display-class signed drivers:'
    Write-Table (Select-DriverRows ($script:AllDrivers | Where-Object { $_.DeviceClass -eq 'Display' }))
    Write-Report 'Recent display TDR events (System log, provider Display, last 30 days):'
    $tdr = @(Get-SafeEvents @{ LogName = 'System'; ProviderName = 'Display'; StartTime = $script:Window30 } 15)
    if ($tdr.Count -eq 0) { Write-Report '(none)' }
    foreach ($e in ($tdr | Sort-Object TimeCreated -Descending)) {
        Write-Report ('[' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '] Display ' + $e.Id + ' ' + $e.LevelDisplayName + ': ' + (Shorten-Text $e.Message 300))
    }
}

Invoke-Section '5. STORAGE (disks, volumes, firmware, health, errors)' {
    try {
        Write-Table (Get-PhysicalDisk | Select-Object DeviceId, FriendlyName, MediaType, BusType, HealthStatus, OperationalStatus, @{n = 'SizeGB'; e = { [math]::Round($_.Size / 1GB, 1) } })
    } catch { Write-Report ('Get-PhysicalDisk failed: ' + $_.Exception.Message) }
    try {
        Write-Table (Get-Disk | Select-Object Number, FriendlyName, PartitionStyle, HealthStatus, OperationalStatus, IsBoot, IsSystem, @{n = 'SizeGB'; e = { [math]::Round($_.Size / 1GB, 1) } })
    } catch { Write-Report ('Get-Disk failed: ' + $_.Exception.Message) }
    try {
        Write-Table (Get-Volume | Select-Object DriveLetter, FileSystemLabel, FileSystem, HealthStatus, @{n = 'SizeGB'; e = { [math]::Round($_.Size / 1GB, 1) } }, @{n = 'FreeGB'; e = { [math]::Round($_.SizeRemaining / 1GB, 1) } })
    } catch { Write-Report ('Get-Volume failed: ' + $_.Exception.Message) }
    Write-Report 'Disk drive firmware (Win32_DiskDrive):'
    Write-Table (Get-CimInstance Win32_DiskDrive | Select-Object Index, Model, FirmwareRevision, InterfaceType, @{n = 'SizeGB'; e = { [math]::Round($_.Size / 1GB, 1) } }, Status)
    Write-Report 'Storage controller / driver rows:'
    Write-Table (Select-DriverRows ($script:AllDrivers | Where-Object { $_.DeviceClass -in @('SCSIAdapter', 'HDC', 'SDHost') }))
    Write-Report 'Storage reliability counters (may need admin; availability depends on drive):'
    try {
        $rel = @(Get-PhysicalDisk | ForEach-Object {
            $d = $_
            try {
                $c = $d | Get-StorageReliabilityCounter -ErrorAction Stop
                [pscustomobject]@{
                    Disk = $d.FriendlyName; Temperature = $c.Temperature; TemperatureMax = $c.TemperatureMax
                    PowerOnHours = $c.PowerOnHours; ReadErrorsTotal = $c.ReadErrorsTotal; ReadErrorsUncorrected = $c.ReadErrorsUncorrected
                    WriteErrorsTotal = $c.WriteErrorsTotal; WriteErrorsUncorrected = $c.WriteErrorsUncorrected
                    Wear = $c.Wear; StartStopCycleCount = $c.StartStopCycleCount
                }
            } catch {
                [pscustomobject]@{ Disk = $d.FriendlyName; Note = 'unavailable (run as administrator, or the drive does not report)' }
            }
        })
        Write-Table $rel
    } catch { Write-Report ('storage reliability counters unavailable: ' + $_.Exception.Message) }
    Write-Report 'Recent storage/disk error events (System log, last 30 days, IDs 7,9,11,15,51,55,98,129,153,157):'
    $diskEv = @(Get-SafeEvents @{ LogName = 'System'; Id = @(7, 9, 11, 15, 51, 55, 98, 129, 153, 157); StartTime = $script:Window30 } 300 | Where-Object {
            $_.Level -in @(1, 2, 3) -and ($_.ProviderName -match 'disk|nvme|storahci|storport|Ntfs|volmgr|volsnap|Kernel-Storage|Spaceport|partmgr' -or $_.Message -match 'disk|NVMe|stornvme|storahci|storage')
        } | Select-Object -First 25)
    if ($diskEv.Count -eq 0) { Write-Report '(none)' }
    foreach ($e in ($diskEv | Sort-Object TimeCreated -Descending | Select-Object -First 25)) {
        Write-Report ('[' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '] ' + $e.ProviderName + ' ' + $e.Id + ' ' + $e.LevelDisplayName + ': ' + (Shorten-Text $e.Message 300))
    }
}

Invoke-Section '6. NETWORK (adapters, drivers, bindings, filters)' {
    try {
        Write-Table (Get-NetAdapter | Sort-Object Name | Select-Object Name, InterfaceDescription, Status, LinkSpeed, MediaType, ifIndex,
            @{n = 'DriverVersion'; e = { $_.DriverVersionString } },
            @{n = 'DriverDate'; e = { $_.DriverDate } },
            @{n = 'DriverProvider'; e = { $_.DriverProvider } })
    } catch { Write-Report ('Get-NetAdapter failed: ' + $_.Exception.Message) }
    Write-Report 'Net-class signed drivers (driver version/date per adapter):'
    Write-Table (Select-DriverRows ($script:AllDrivers | Where-Object { $_.DeviceClass -eq 'Net' }))
    Write-Report 'Enabled network bindings/filters (look for VPN, Hyper-V/WSL virtual switch, antivirus/NDIS filters):'
    try {
        Write-Table (Get-NetAdapterBinding -ErrorAction Stop | Where-Object { $_.Enabled } | Sort-Object Name, ComponentID | Select-Object Name, ComponentID, DisplayName)
    } catch { Write-Report ('Get-NetAdapterBinding failed: ' + $_.Exception.Message) }
    Write-Report 'Bluetooth-class signed drivers:'
    Write-Table (Select-DriverRows ($script:AllDrivers | Where-Object { $_.DeviceClass -eq 'Bluetooth' }))
    try {
        if (Get-Command Get-VMSwitch -ErrorAction SilentlyContinue) {
            $vmsw = @(Get-VMSwitch -ErrorAction Stop)
            Write-Report 'Hyper-V virtual switches:'
            if ($vmsw.Count -eq 0) { Write-Report '(none)' } else { Write-Table ($vmsw | Select-Object Name, SwitchType, NetAdapterInterfaceDescription) }
        }
    } catch { Write-Report ('Hyper-V switches: unavailable (' + $_.Exception.Message + ') - run as administrator to check') }
}

Invoke-Section '7. OTHER THIRD-PARTY DRIVERS, PROBLEM DEVICES, RECENT DRIVERS' {
    $skip = @('Display', 'Net', 'SCSIAdapter', 'HDC', 'SDHost')
    $other = @($script:AllDrivers | Where-Object {
        $_.DeviceClass -notin $skip -and $_.DriverProviderName -and ($_.DriverProviderName -notmatch '^Microsoft')
    })
    Write-Report 'Non-Microsoft signed drivers (excluding Display/Net/storage, shown above):'
    Write-Table (Select-DriverRows $other)
    Write-Report 'Present devices with a non-OK status or problem code:'
    try {
        $bad = @(Get-PnpDevice -PresentOnly -ErrorAction Stop | Where-Object { $_.Status -ne 'OK' -or ($null -ne $_.Problem -and $_.Problem -ne 0) } | Sort-Object Class, FriendlyName | Select-Object Class, FriendlyName, Status, Problem, InstanceId)
        Write-Table $bad
    } catch { Write-Report ('Get-PnpDevice failed: ' + $_.Exception.Message) }
    Write-Report 'Newest 25 third-party drivers by DriverDate:'
    try {
        $recent = @($script:AllDrivers | Where-Object { $_.DeviceClass -notin $skip -and $_.DriverProviderName -and ($_.DriverProviderName -notmatch '^Microsoft') } |
            Sort-Object { try { [datetime]$_.DriverDate } catch { [datetime]'1900-01-01' } } -Descending | Select-Object -First 25)
        Write-Table (Select-DriverRows $recent)
    } catch { Write-Report ('recent driver listing failed: ' + $_.Exception.Message) }
}

Invoke-Section '8. CRASH SETTINGS, DUMPS, LIVE KERNEL REPORTS' {
    $cc = Get-ItemProperty -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl' -ErrorAction Stop
    foreach ($n in @('CrashDumpEnabled', 'DumpFile', 'MinidumpDir', 'DumpFileSize', 'AutoReboot', 'LogEvent', 'Overwrite', 'IgnorePagefileSize', 'AlwaysKeepMemoryDump', 'DedicatedDumpFile', 'DedicatedDumpFileSize', 'MinidumpsCount', 'DumpFilters')) {
        $val = $null
        if ($cc.PSObject.Properties.Name -contains $n) { $val = $cc.PSObject.Properties[$n].Value }
        if ($n -eq 'CrashDumpEnabled') { Write-Report ('  ' + $n + ' = ' + $val + ' (' + (Get-CrashDumpLabel $val) + ')') }
        else { Write-Report ('  ' + $n + ' = ' + $val) }
    }
    $sysDriveLetter = ($env:SystemDrive -replace ':', '')
    try {
        $v = Get-Volume -DriveLetter $sysDriveLetter -ErrorAction Stop
        Write-Report ('System volume   : ' + $v.DriveLetter + ': | filesystem ' + $v.FileSystem + ' | health ' + $v.HealthStatus + ' | size ' + [math]::Round($v.Size / 1GB, 1) + ' GB | free ' + [math]::Round($v.SizeRemaining / 1GB, 1) + ' GB')
    } catch { Write-Report ('System volume   : unavailable (' + $_.Exception.Message + ')') }

    $miniDir = Join-Path $env:SystemRoot 'Minidump'
    $miniFiles = @()
    try {
        $miniFiles = @(Get-ChildItem -LiteralPath $miniDir -Filter '*.dmp' -File -ErrorAction Stop | Sort-Object LastWriteTime -Descending)
        if ($miniFiles.Count -eq 0) { Write-Report ('Minidump dir    : ' + $miniDir + ' (no .dmp files)') }
        else {
            Write-Report ('Minidump dir    : ' + $miniDir + ' (' + $miniFiles.Count + ' file(s), newest first)')
            Write-Table ($miniFiles | Select-Object Name, @{n = 'SizeKB'; e = { [math]::Round($_.Length / 1KB, 1) } }, LastWriteTime)
        }
    } catch {
        Write-Report ('Minidump dir    : ' + $miniDir + ' NOT readable (' + $_.Exception.Message + ')' + ' - run as administrator')
    }
    $memDump = Join-Path $env:SystemRoot 'MEMORY.DMP'
    try {
        $md = Get-Item -LiteralPath $memDump -ErrorAction Stop
        Write-Report ('MEMORY.DMP      : present | ' + [math]::Round($md.Length / 1MB, 1) + ' MB | modified ' + $md.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'))
    } catch { Write-Report ('MEMORY.DMP      : not present (' + $memDump + ')') }

    Write-Report 'LiveKernelReports files (last 30 days, newest 20; includes WATCHDOG live dumps):'
    $lkrDir = Join-Path $env:SystemRoot 'LiveKernelReports'
    try {
        $lkr = @(Get-ChildItem -LiteralPath $lkrDir -Filter '*.dmp' -File -Recurse -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -ge $script:Window30 } | Sort-Object LastWriteTime -Descending | Select-Object -First 20)
        if ($lkr.Count -eq 0) { Write-Report '(none)' }
        else {
            Write-Table ($lkr | Select-Object @{n = 'Folder'; e = { $_.Directory.Name } }, Name, @{n = 'SizeMB'; e = { [math]::Round($_.Length / 1MB, 1) } }, LastWriteTime)
        }
    } catch { Write-Report ('LiveKernelReports: unavailable (' + $_.Exception.Message + ')') }

    Write-Report 'Copying newest minidumps (up to 3, <= 100 MB each) into Morefine-minidumps folder:'
    if ($miniFiles.Count -gt 0) {
        $dumpOut = Join-Path $OutputDirectory 'Morefine-minidumps'
        try {
            if (-not (Test-Path -LiteralPath $dumpOut)) { New-Item -ItemType Directory -Path $dumpOut -Force | Out-Null }
            $copied = 0
            foreach ($f in $miniFiles) {
                if ($copied -ge 3) { break }
                if ($f.Length -le 100MB) {
                    $dest = Join-Path $dumpOut $f.Name
                    Copy-Item -LiteralPath $f.FullName -Destination $dest -Force -ErrorAction Stop
                    Write-Report ('  copied: ' + $dest + ' (' + [math]::Round($f.Length / 1KB, 1) + ' KB)')
                    $copied++
                } else { Write-Report ('  skipped large file: ' + $f.Name + ' (' + [math]::Round($f.Length / 1MB, 1) + ' MB)') }
            }
            if ($copied -eq 0) { Write-Report '  (none copied)' }
        } catch { Write-Report ('  minidump copy failed: ' + $_.Exception.Message) }
    } else { Write-Report '  (no minidumps available to copy)' }
}

Invoke-Section '9. CRASH EVENTS & HARDWARE ERRORS' {
    Write-Report '--- BugCheck 1001 events (System log, last 90 days) ---'
    $bugchecks = @(Get-SafeEvents @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-WER-SystemErrorReporting'; Id = 1001; StartTime = $script:WindowStart } 30)
    if ($bugchecks.Count -eq 0) {
        $alt = @(Get-SafeEvents @{ LogName = 'System'; Id = 1001; StartTime = $script:WindowStart } 60)
        $bugchecks = @($alt | Where-Object { $_.ProviderName -match 'SystemErrorReporting|BugCheck' -or $_.Message -match 'bugcheck' })
    }
    if ($bugchecks.Count -eq 0) { Write-Report '(none found)' }
    foreach ($e in ($bugchecks | Sort-Object TimeCreated)) {
        Write-Report ('[' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '] ' + $e.ProviderName + ' ' + $e.Id + ' (' + $e.LevelDisplayName + '): ' + (Shorten-Text $e.Message 700))
    }

    Write-Report ''
    Write-Report '--- Kernel-Power 41 events (System log, last 90 days) ---'
    $kp41 = @(Get-SafeEvents @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-Kernel-Power'; Id = 41; StartTime = $script:WindowStart } 30)
    if ($kp41.Count -eq 0) { Write-Report '(none found)' }
    foreach ($e in ($kp41 | Sort-Object TimeCreated)) {
        $sum = Format-EventDataSummary $e @('BugcheckCode', 'BugcheckParameter1', 'BugcheckParameter2', 'BugcheckParameter3', 'BugcheckParameter4', 'SleepInProgress', 'PowerButtonTimestamp', 'BootAppStatus', 'ConnectedStandbyInProgress', 'Checkpoint', 'CsEntryScenarioInstanceId', 'LongPowerButtonPressDetected') 700
        Write-Report ('[' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '] Kernel-Power 41: ' + $sum)
    }

    Write-Report ''
    Write-Report '--- EventLog 6008 unexpected-shutdown events (System log, last 90 days) ---'
    $ev6008 = @(Get-SafeEvents @{ LogName = 'System'; ProviderName = 'EventLog'; Id = 6008; StartTime = $script:WindowStart } 20)
    if ($ev6008.Count -eq 0) { Write-Report '(none found)' }
    foreach ($e in ($ev6008 | Sort-Object TimeCreated)) {
        Write-Report ('[' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '] EventLog 6008: ' + (Shorten-Text $e.Message 400))
    }

    Write-Report ''
    Write-Report '--- WHEA-Logger hardware error events (System log, last 30 days) ---'
    $whea = @(Get-SafeEvents @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-WHEA-Logger'; StartTime = $script:Window30 } 15)
    if ($whea.Count -eq 0) { Write-Report '(none found)' }
    foreach ($e in ($whea | Sort-Object TimeCreated)) {
        Write-Report ('[' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '] WHEA ' + $e.Id + ' (' + $e.LevelDisplayName + '): ' + (Shorten-Text $e.Message 500))
    }

    Write-Report ''
    Write-Report '--- Last 15 Critical/Error events in System log (last 14 days, any provider) ---'
    $sysErr = @(Get-SafeEvents @{ LogName = 'System'; Level = @(1, 2); StartTime = $script:Window14 } 15)
    if ($sysErr.Count -eq 0) { Write-Report '(none found)' }
    foreach ($e in ($sysErr | Sort-Object TimeCreated -Descending)) {
        Write-Report ('[' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '] ' + $e.ProviderName + ' ' + $e.Id + ' (' + $e.LevelDisplayName + '): ' + (Shorten-Text $e.Message 240))
    }

    Write-Report ''
    Write-Report '--- Application Error/Hang events (Application log, IDs 1000/1002, last 14 days, newest 10) ---'
    $appErr = @(Get-SafeEvents @{ LogName = 'Application'; Id = @(1000, 1002); StartTime = $script:Window14 } 10)
    if ($appErr.Count -eq 0) { Write-Report '(none found)' }
    foreach ($e in ($appErr | Sort-Object TimeCreated -Descending)) {
        Write-Report ('[' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '] ' + $e.ProviderName + ' ' + $e.Id + ': ' + (Shorten-Text $e.Message 300))
    }
}

Invoke-Section '10. POWER & SLEEP' {
    Write-Report 'powercfg /a (available sleep states; S0 Low Power Idle = Modern Standby, S3 = classic sleep):'
    $pa = (& powercfg.exe /a 2>&1 | Out-String)
    Write-Block $pa
    Write-Report ''
    Write-Report 'powercfg /getactivescheme:'
    Write-Block ((& powercfg.exe /getactivescheme 2>&1 | Out-String))
    Write-Report ''
    Write-Report 'powercfg /lastwake:'
    Write-Block ((& powercfg.exe /lastwake 2>&1 | Out-String))
    Write-Report ''
    Write-Report 'Fast startup / hibernation registry values:'
    try {
        $sp = Get-ItemProperty -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power' -ErrorAction Stop
        Write-Report ('  HiberbootEnabled = ' + $sp.HiberbootEnabled)
    } catch { Write-Report ('  HiberbootEnabled: unavailable (' + $_.Exception.Message + ')') }
    try {
        $pw = Get-ItemProperty -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' -ErrorAction Stop
        foreach ($n in @('HibernateEnabled', 'HibernateEnabledDefault', 'PlatformAoAcOverride', 'CsEnabled')) {
            if ($pw.PSObject.Properties.Name -contains $n) { Write-Report ('  ' + $n + ' = ' + $pw.PSObject.Properties[$n].Value) }
            else { Write-Report ('  ' + $n + ' = (not set)') }
        }
    } catch { Write-Report ('  Power policy values: unavailable (' + $_.Exception.Message + ')') }
}

Invoke-Section '11. SOFTWARE, UPDATES, RUNNING PROCESSES' {
    Write-Report 'Recent hotfixes (newest 10):'
    try {
        Write-Table (Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 10 HotFixID, Description, InstalledOn)
    } catch { Write-Report ('Get-HotFix failed: ' + $_.Exception.Message) }

    Write-Report 'Windows Update client events (System log, provider Microsoft-Windows-WindowsUpdateClient, IDs 19/20, last 30 days, newest 15):'
    $wu = @(Get-SafeEvents @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-WindowsUpdateClient'; Id = @(19, 20); StartTime = $script:Window30 } 30)
    if ($wu.Count -eq 0) { Write-Report '(none found)' }
    foreach ($e in ($wu | Sort-Object TimeCreated -Descending | Select-Object -First 15)) {
        Write-Report ('[' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '] ' + $e.Id + ' (' + $e.LevelDisplayName + '): ' + (Shorten-Text $e.Message 200))
    }

    $notableRe = 'vpn|wireguard|tailscale|zerotier|nord|proton|expressvpn|surfshark|openvpn|antivirus|defender|kaspersky|norton|malwarebytes|bitdefender|avast|avg|eset|mcafee|sophos|crowdstrike|sentinelone|virtualbox|vmware|hyper-v|docker|wsl|wireshark|ollama|lm ?studio|adrenalin|amd|ryzen|afterburner|rivatuner|fan ?control|fanspeed|hwinfo|hwmonitor|armoury|aorus|rgb|icue|openrgb|razer|logitech|steelseries'
    $apps = @(Get-InstalledApps)
    $notableApps = @()
    foreach ($a in $apps) {
        $joined = (($a.Name, $a.Publisher, $a.Version) -join ' ')
        if ($joined -match $notableRe) { $notableApps += $a }
    }
    Write-Report ('Installed programs: ' + $apps.Count + ' found; notable matches for crash/GPU/network/AI tools: ' + $notableApps.Count)
    foreach ($a in $notableApps) {
        Write-Report ('  MATCH: ' + $a.Name + ' | ' + $a.Version + ' | ' + $a.Publisher + ' | ' + $a.Installed)
    }
    Write-Report 'Full installed program list (Name | Version | Publisher | InstalledDate):'
    foreach ($a in $apps) {
        Write-Report ('  ' + $a.Name + ' | ' + $a.Version + ' | ' + $a.Publisher + ' | ' + $a.Installed)
    }

    Write-Report ''
    Write-Report 'Top 10 processes by working set at collection time:'
    try {
        Write-Table (Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 10 Name, Id, @{n = 'MemMB'; e = { [math]::Round($_.WorkingSet64 / 1MB) } })
    } catch { Write-Report ('process list failed: ' + $_.Exception.Message) }
    Write-Report 'Running processes matching notable tools:'
    try {
        $np = @(Get-Process | Where-Object { $_.Name -match 'ollama|lmstudio|docker|vpn|wireguard|tailscale|zerotier|openvpn|nord|proton|virtualbox|vmware|hyper-v' } | Select-Object -ExpandProperty Name -Unique | Sort-Object)
        if ($np.Count -eq 0) { Write-Report '(none)' } else { Write-Report ('  ' + ($np -join ', ')) }
    } catch { Write-Report ('notable process check failed: ' + $_.Exception.Message) }
}

Invoke-Section '12. COLLECTION NOTES' {
    Write-Report ('Report file      : ' + $script:ReportPath)
    Write-Report ('Output folder    : ' + $OutputDirectory)
    Write-Report ('Running as admin : ' + $script:Admin)
    if (-not $script:Admin) {
        Write-Report 'NOTE: not elevated. C:\Windows\Minidump, MEMORY.DMP details and some storage counters may be blocked.'
        Write-Report '      Re-run the .bat and accept the UAC prompt (or right-click the .bat -> Run as administrator) for a full report.'
    }
    Write-Report 'Read-only collection: no system settings, drivers, services, registry, logs or files outside the output folder were changed.'
    Write-Report 'What to bring back: this report .txt file (and the Morefine-minidumps folder if it was created).'
}

Write-Host ''
Write-Host ('Report written: ' + $script:ReportPath)
if (Test-Path -LiteralPath (Join-Path $OutputDirectory 'Morefine-minidumps')) {
    Write-Host ('Minidumps copied to: ' + (Join-Path $OutputDirectory 'Morefine-minidumps'))
}
