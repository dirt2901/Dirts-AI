#requires -Version 5.1
<#
.SYNOPSIS
  update-wifi-driver - download the MediaTek RZ616 Wi-Fi driver 3.6.0.1434 from
  Z:\software into Downloads and install it, with live progress and error report.

.DESCRIPTION
  Portable helper for the RYZEN5600GT machine. Run it through Update-WiFi-Driver.bat
  (double-click), which asks for administrator rights (needed to install a driver).
  Steps:
    1. Find Z:\software\MediaTek_WLAN_v3.6.0.1434.cab (fallback UNC path).
    2. Download it into the real Downloads folder with a progress line every second
       (kept there), verify its SHA-256 and show the active RZ616 driver version.
    3. Extract the .cab to %TEMP% with expand.exe, check the driver files/signature.
    4. If an RZ616 device (VEN_14C3 DEV_0616/7922) is present, install the driver
       with "pnputil /add-driver <inf> /install" and verify the new driver version.
    5. Write update-wifi-report-<COMPUTERNAME>-<timestamp>.txt next to the script
       (or fallback: current folder, TEMP, profile) with every step and any errors.

.PARAMETER DriverCab
  Source cab. Default: Z:\software\MediaTek_WLAN_v3.6.0.1434.cab, fallback
  \\dirty1\share\software\MediaTek_WLAN_v3.6.0.1434.cab.

.PARAMETER ExpectedSha256
  Expected SHA-256 of the driver cab. Default is the hash of the MediaTek
  3.6.0.1434 cab placed in Z:\software. Empty string skips the hash check.

.PARAMETER TargetVersion
  Driver version expected after installation (default 3.6.0.1434).

.PARAMETER DownloadDir
  Folder or file where the downloaded cab is kept. Default: the real Downloads
  folder + \MediaTek_WLAN_v3.6.0.1434.cab.

.PARAMETER OutputDirectory
  Folder for the report. Default: script folder, then current folder, then TEMP, then profile.
#>
[CmdletBinding()]
param(
    [string]$DriverCab = '',
    [string]$ExpectedSha256 = 'bb5be3f3230bab79e2dbd06d98964f5111af8525af0cd9d698489718f26e0d5f',
    [string]$TargetVersion = '3.6.0.1434',
    [string]$DownloadDir = '',
    [string]$OutputDirectory = ''
)

$ErrorActionPreference = 'Continue'
$ProgressPreference = 'SilentlyContinue'
$sourceName = 'MediaTek_WLAN_v3.6.0.1434.cab'
$defaultSource = 'Z:\software\' + $sourceName
$uncSource = '\\dirty1\share\software\' + $sourceName

# ---------------------------------------------------------------------------
# Report file (portable: next to the script, else current folder, else TEMP)
# ---------------------------------------------------------------------------
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$hostTag = 'unknown'
if ($env:COMPUTERNAME) { $hostTag = $env:COMPUTERNAME }
$hostTag = ($hostTag -replace '[^A-Za-z0-9._-]', '_')
$reportName = 'update-wifi-report-' + $hostTag + '-' + $stamp + '.txt'

function New-ReportFile {
    param([string]$Dir)
    if ([string]::IsNullOrWhiteSpace($Dir)) { return $null }
    try {
        if (-not (Test-Path -LiteralPath $Dir)) {
            New-Item -ItemType Directory -Path $Dir -Force -ErrorAction Stop | Out-Null
        }
        $p = Join-Path $Dir $reportName
        Set-Content -LiteralPath $p -Value '' -Encoding UTF8 -ErrorAction Stop
        return $p
    } catch { return $null }
}

$reportCandidates = New-Object System.Collections.Generic.List[string]
if (-not [string]::IsNullOrWhiteSpace($OutputDirectory)) { $reportCandidates.Add($OutputDirectory) }
if ($PSScriptRoot) { $reportCandidates.Add($PSScriptRoot) }
try { if ((Get-Location).Path) { $reportCandidates.Add((Get-Location).Path) } } catch { }
if ($env:TEMP) { $reportCandidates.Add($env:TEMP) }
if ($env:USERPROFILE) { $reportCandidates.Add($env:USERPROFILE) }
$script:ReportPath = ''
foreach ($cand in $reportCandidates) {
    $tryPath = New-ReportFile -Dir $cand
    if ($tryPath) { $script:ReportPath = $tryPath; break }
}
if (-not $script:ReportPath) {
    $script:ReportPath = Join-Path ([System.IO.Path]::GetTempPath()) $reportName
    Set-Content -LiteralPath $script:ReportPath -Value '' -Encoding UTF8 -ErrorAction SilentlyContinue
}

function Write-Both {
    param([string]$Text = '', [string]$Color = '')
    try { Add-Content -LiteralPath $script:ReportPath -Value $Text -Encoding UTF8 -ErrorAction Stop } catch { }
    if ($Color) { Write-Host $Text -ForegroundColor $Color } else { Write-Host $Text }
}

function Write-Detail {
    param([string]$Text = '')
    try { Add-Content -LiteralPath $script:ReportPath -Value $Text -Encoding UTF8 -ErrorAction Stop } catch { }
}

function Show-Info {
    param([string]$Text = '', [string]$Color = '')
    if ($Color) { Write-Host $Text -ForegroundColor $Color } else { Write-Host $Text }
}

function Format-Bytes {
    param([double]$Bytes = 0)
    if ($Bytes -ge 1073741824) { return ('{0:N2} GB' -f ($Bytes / 1073741824)) }
    if ($Bytes -ge 1048576) { return ('{0:N2} MB' -f ($Bytes / 1048576)) }
    if ($Bytes -ge 1024) { return ('{0:N1} KB' -f ($Bytes / 1024)) }
    return ('{0:N0} B' -f $Bytes)
}

function Get-InnerMessage {
    param($ErrorRecordOrException)
    $ex = $ErrorRecordOrException
    if ($ex -is [System.Management.Automation.ErrorRecord]) { $ex = $ex.Exception }
    while ($ex -and $ex.InnerException) { $ex = $ex.InnerException }
    if ($ex -and $ex.Message) { return [string]$ex.Message }
    return [string]$ErrorRecordOrException
}

function Get-Sha256Hex {
    param([string]$Path)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $fs = $null
    try {
        $fs = [System.IO.FileStream]::new($Path, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite, 1048576, [System.IO.FileOptions]::SequentialScan)
        $hash = $sha.ComputeHash($fs)
        return (([System.BitConverter]::ToString($hash) -replace '-', '').ToLowerInvariant())
    } finally {
        if ($fs) { $fs.Dispose() }
        if ($sha) { $sha.Dispose() }
    }
}

function Get-DownloadsFolder {
    try {
        $shell = New-Object -ComObject Shell.Application
        $folder = $shell.NameSpace('shell:Downloads')
        if ($folder -and $folder.Self -and $folder.Self.Path) {
            $p = [string]$folder.Self.Path
            if ($p -and (Test-Path -LiteralPath $p)) { return $p }
        }
    } catch { }
    $p = Join-Path $env:USERPROFILE 'Downloads'
    if (-not (Test-Path -LiteralPath $p)) {
        try { New-Item -ItemType Directory -Path $p -Force -ErrorAction SilentlyContinue | Out-Null } catch { }
    }
    return $p
}

function Invoke-DriverDownload {
    param([string]$SourcePath, [string]$DestPath, [int]$StallSeconds = 20, [int]$MaxSeconds = 180, [int]$BufferKB = 64, [double]$PauseSeconds = 1.0)
    $bufferSize = $BufferKB * 1024
    Write-Both ''
    Write-Both ('--- Download: ' + $SourcePath + ' -> ' + $DestPath + ' ---')
    $outcome = 'ERROR'
    $errorText = ''
    $totalBytes = [int64]0
    $sourceLength = [int64]0
    $durationSec = 0.0
    $pauses = New-Object System.Collections.Generic.List[object]
    $maxGap = 0.0
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    $srcStream = $null
    $dstStream = $null
    $cts = $null
    try {
        $fi = Get-Item -LiteralPath $SourcePath -ErrorAction Stop
        $sourceLength = [int64]$fi.Length
        Write-Both ('Source cab: ' + $fi.FullName + '; ' + (Format-Bytes $sourceLength) + ' (' + $sourceLength + ' bytes)')
        $srcOpts = ([System.IO.FileOptions]::SequentialScan -bor [System.IO.FileOptions]::Asynchronous)
        $srcStream = [System.IO.FileStream]::new($fi.FullName, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite, $bufferSize, $srcOpts)
        $dstDir = [System.IO.Path]::GetDirectoryName($DestPath)
        if ($dstDir -and -not (Test-Path -LiteralPath $dstDir)) {
            New-Item -ItemType Directory -Path $dstDir -Force -ErrorAction Stop | Out-Null
        }
        $dstStream = [System.IO.FileStream]::new($DestPath, [System.IO.FileMode]::Create, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None, $bufferSize, [System.IO.FileOptions]::SequentialScan)
        $cts = [System.Threading.CancellationTokenSource]::new()
        $buffer = [byte[]]::new($bufferSize)
        $lastData = 0.0
        $lastPrint = -10.0
        $lastPrintBytes = [int64]0
        $lastPrintTime = 0.0
        $stallMs = $StallSeconds * 1000
        $maxMs = $MaxSeconds * 1000
        while ($true) {
            $finished = $false
            $readError = $null
            $task = $null
            try {
                $task = $srcStream.ReadAsync($buffer, 0, $buffer.Length, $cts.Token)
                $finished = $task.Wait($stallMs)
            } catch { $readError = $_ }
            if ($readError) {
                $outcome = 'ERROR'
                $errorText = ('read error: ' + (Get-InnerMessage $readError))
                Write-Both ('  !! ERROR: ' + $errorText) 'Red'
                break
            }
            if (-not $finished) {
                $now = $sw.Elapsed.TotalSeconds
                $gapNow = $now - $lastData
                if ($gapNow -gt $maxGap) { $maxGap = $gapNow }
                $outcome = 'STALLED'
                $errorText = ('no data for ' + [math]::Round($gapNow, 1) + ' s (aborted; got ' + (Format-Bytes $totalBytes) + ' of ' + (Format-Bytes $sourceLength) + ')')
                Write-Both ('  !! STALL: ' + $errorText) 'Red'
                try { $cts.Cancel() } catch { }
                break
            }
            $n = 0
            try { $n = $task.Result } catch {
                $outcome = 'ERROR'
                $errorText = ('read error: ' + (Get-InnerMessage $_))
                Write-Both ('  !! ERROR: ' + $errorText) 'Red'
                break
            }
            $now = $sw.Elapsed.TotalSeconds
            if ($n -le 0) { $outcome = 'OK'; break }
            $gap = $now - $lastData
            if ($lastData -gt 0 -and $gap -ge $PauseSeconds) {
                $pauses.Add([pscustomobject]@{ AtSec = [math]::Round($lastData, 1); Seconds = [math]::Round($gap, 1) })
                Write-Both ('  !! PAUSE: ' + [math]::Round($gap, 1) + ' s without data at t=' + [math]::Round($lastData, 1) + ' s') 'Yellow'
            }
            if ($gap -gt $maxGap) { $maxGap = $gap }
            $lastData = $now
            $totalBytes += $n
            try { $dstStream.Write($buffer, 0, $n) } catch {
                $outcome = 'WRITE_ERROR'
                $errorText = ('write error: ' + (Get-InnerMessage $_))
                Write-Both ('  !! WRITE ERROR: ' + $errorText) 'Red'
                break
            }
            if (($now - $lastPrint) -ge 1.0) {
                $lastPrint = $now
                $avgNow = 0.0
                if ($now -gt 0) { $avgNow = ($totalBytes / 1MB) / $now }
                $dt = $now - $lastPrintTime
                $intRate = 0.0
                if ($dt -gt 0) { $intRate = (([double]($totalBytes - $lastPrintBytes)) / 1MB) / $dt }
                $lastPrintBytes = $totalBytes
                $lastPrintTime = $now
                $pct = 0
                if ($sourceLength -gt 0) { $pct = [int][math]::Min(100.0, (100.0 * $totalBytes) / $sourceLength) }
                Write-Both ('    t=' + ([math]::Round($now, 1).ToString()).PadLeft(5) + ' s  ' + (Format-Bytes $totalBytes).PadLeft(10) + ' / ' + (Format-Bytes $sourceLength) + ' (' + $pct + '%)  now ' + ('{0:N2}' -f $intRate) + ' MB/s  avg ' + ('{0:N2}' -f $avgNow) + ' MB/s')
            }
            if ($maxMs -gt 0 -and $sw.Elapsed.TotalMilliseconds -ge $maxMs) {
                $outcome = 'TIME_LIMIT'
                $errorText = ('time limit ' + $MaxSeconds + ' s reached while still downloading')
                Write-Both ('  !! TIME_LIMIT: ' + $errorText) 'Yellow'
                try { $cts.Cancel() } catch { }
                break
            }
        }
        if ($outcome -eq 'OK') {
            try { $dstStream.Flush($true) } catch { }
            if ($sourceLength -ge 0 -and $totalBytes -ne $sourceLength) {
                $outcome = 'TRUNCATED'
                $errorText = ('downloaded ' + (Format-Bytes $totalBytes) + ' of ' + (Format-Bytes $sourceLength))
            }
        }
    } catch {
        $outcome = 'ERROR'
        $errorText = (Get-InnerMessage $_)
        Write-Both ('  !! ERROR: ' + $errorText) 'Red'
    } finally {
        $sw.Stop()
        $durationSec = $sw.Elapsed.TotalSeconds
        try { if ($cts) { $cts.Cancel() } } catch { }
        try { if ($dstStream) { $dstStream.Dispose() } } catch { }
        try { if ($srcStream) { $srcStream.Dispose() } } catch { }
        try { if ($cts) { $cts.Dispose() } } catch { }
    }
    if ($outcome -ne 'OK') {
        try { if (Test-Path -LiteralPath $DestPath) { Remove-Item -LiteralPath $DestPath -Force -ErrorAction SilentlyContinue } } catch { }
    }
    $avg = 0.0
    if ($durationSec -gt 0) { $avg = [math]::Round(($totalBytes / 1MB) / $durationSec, 2) }
    return [pscustomobject]@{
        Outcome = $outcome; Bytes = $totalBytes; SourceLength = $sourceLength; DurationSec = [math]::Round($durationSec, 2)
        AvgMBps = $avg; Pauses = @($pauses.ToArray()); MaxGapSec = [math]::Round($maxGap, 2); Error = $errorText
    }
}

# ---------------------------------------------------------------------------
# Start
# ---------------------------------------------------------------------------
$runStart = Get-Date
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
$script:Errors = New-Object System.Collections.Generic.List[string]

function Add-Err {
    param([string]$Text)
    $script:Errors.Add($Text)
}

Write-Both 'update-wifi-driver - MediaTek RZ616 Wi-Fi driver update'
Write-Both ('=' * 78)
Write-Both ('Generated   : ' + $runStart.ToString('yyyy-MM-dd HH:mm:ss zzz'))
Write-Both ('Computer    : ' + $env:COMPUTERNAME + '   User: ' + $env:USERNAME + '   Administrator: ' + $isAdmin)
Write-Both ('PowerShell  : ' + $PSVersionTable.PSVersion.ToString())
Write-Both ('Target ver  : ' + $TargetVersion + '   Expected SHA: ' + $ExpectedSha256)
Write-Both ('Report file : ' + $script:ReportPath)
Write-Both ''

if (-not $isAdmin) {
    $msg = 'Administrator rights required. Run Update-WiFi-Driver.bat (double-click, accept UAC) or run this script from an elevated PowerShell.'
    Add-Err $msg
    Write-Both ('[ERROR] ' + $msg) 'Red'
    Write-Both '== ERRORS RECORDED =='
    Write-Both ('[ERROR] ' + $msg)
    Show-Info ('ERROR: ' + $msg) 'Red'
    Show-Info ('Report saved to: ' + $script:ReportPath)
    exit 2
}

# Source cab
$candidates = @()
if (-not [string]::IsNullOrWhiteSpace($DriverCab)) { $candidates += $DriverCab }
else { $candidates += $defaultSource; $candidates += $uncSource }
$pickedSource = $candidates[0]
$sourceExists = $false
foreach ($c in $candidates) {
    if (Test-Path -LiteralPath $c -PathType Leaf) { $pickedSource = $c; $sourceExists = $true; break }
}
if ($sourceExists) { try { $rp = Resolve-Path -LiteralPath $pickedSource -ErrorAction Stop; if ($rp) { $pickedSource = $rp.Path } } catch { } }
$cabFileName = [System.IO.Path]::GetFileName($pickedSource)
if ([string]::IsNullOrWhiteSpace($cabFileName)) { $cabFileName = $sourceName }
Write-Both ('Source cab  : ' + $pickedSource + '   exists=' + $sourceExists)

$downloadsDir = Get-DownloadsFolder
$destCab = $DownloadDir
if ([string]::IsNullOrWhiteSpace($destCab)) {
    $destCab = Join-Path $downloadsDir $cabFileName
} elseif (Test-Path -LiteralPath $destCab -PathType Container) {
    $destCab = Join-Path $destCab $cabFileName
} elseif ($destCab.EndsWith('\') -or $destCab.EndsWith('/')) {
    $destCab = Join-Path $destCab $cabFileName
}
try { $destCab = [System.IO.Path]::GetFullPath($destCab) } catch { }
Write-Both ('Download to : ' + $destCab)
Show-Info ('Source: ' + $pickedSource) 'Cyan'
Show-Info ('Download to: ' + $destCab) 'Cyan'

if (-not $sourceExists) {
    $msg = 'Driver cab not found: ' + $pickedSource + ' (is Z: mapped / \\dirty1\share reachable?)'
    Add-Err $msg
    Write-Both ('[ERROR] ' + $msg) 'Red'
    Write-Both ''
    Write-Both '== ERRORS RECORDED =='
    Write-Both ('[ERROR] ' + $msg)
    Show-Info ('ERROR: ' + $msg) 'Red'
    Show-Info ('Report saved to: ' + $script:ReportPath)
    exit 1
}

# Current device / driver state
function Get-Rz616Info {
    $devs = @(Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.InstanceId -match 'VEN_14C3&DEV_(0616|7922)' })
    $out = @()
    foreach ($d in $devs) {
        $ver = ''
        try { $ver = [string](Get-PnpDeviceProperty -InstanceId $d.InstanceId -KeyName 'DEVPKEY_Device_DriverVersion' -ErrorAction Stop).Data } catch { }
        $hws = @()
        try {
            $hp = Get-PnpDeviceProperty -InstanceId $d.InstanceId -KeyName 'DEVPKEY_Device_HardwareIds' -ErrorAction Stop
            if ($hp.Data) { $hws = @($hp.Data | ForEach-Object { [string]$_ }) }
        } catch { }
        $out += [pscustomobject]@{ FriendlyName = $d.FriendlyName; Status = [string]$d.Status; InstanceId = $d.InstanceId; DriverVersion = $ver; HardwareIds = $hws }
    }
    return $out
}

$devBefore = @(Get-Rz616Info)
Write-Both ''
Write-Both '== RZ616 device before update =='
if ($devBefore.Count -eq 0) {
    Write-Both '(no RZ616 device with PCI VEN_14C3 DEV_0616 or DEV_7922 found)'
    Show-Info '  No RZ616 device found on this machine.' 'Yellow'
} else {
    foreach ($d in $devBefore) {
        Write-Both ('Device: ' + $d.FriendlyName + ' | Status=' + $d.Status + ' | DriverVersion=' + $d.DriverVersion + ' | ' + $d.InstanceId)
        if (@($d.HardwareIds).Count -gt 0) { Write-Both ('Hardware IDs: ' + (@($d.HardwareIds) -join '; ')) }
        Show-Info ('  RZ616: ' + $d.FriendlyName + ' | Status=' + $d.Status + ' | Driver ' + $d.DriverVersion)
    }
}
$currentVersion = ''
if ($devBefore.Count -gt 0) { $currentVersion = [string]$devBefore[0].DriverVersion }

if ($devBefore.Count -gt 0 -and $currentVersion -eq $TargetVersion) {
    Write-Both ('[OK] RZ616 driver is already ' + $TargetVersion + '. Nothing to install.')
    Write-Both '== ERRORS RECORDED =='
    Write-Both 'No errors recorded.'
    Write-Both ''
    Write-Both ('Run finished: ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz') + ' (elapsed ' + [int]((Get-Date) - $runStart).TotalSeconds + ' s)')
    Write-Both '== END OF REPORT =='
    Show-Info ('Driver is already ' + $TargetVersion + '. Nothing to do.') 'Green'
    Show-Info ('Report saved to: ' + $script:ReportPath) 'Green'
    exit 0
}

# Download cab
$needDownload = $true
if (Test-Path -LiteralPath $destCab -PathType Leaf) {
    try {
        $existingHash = Get-Sha256Hex -Path $destCab
        if ((-not $ExpectedSha256) -or ($existingHash -eq $ExpectedSha256.Trim().ToLower())) {
            $needDownload = $false
            Write-Both ('[OK] Driver cab already in Downloads and hash matches: ' + $destCab + ' (SHA-256 ' + $existingHash + ')') 'Green'
            Show-Info ('  Already downloaded: ' + $destCab) 'Green'
        } else {
            Write-Both ('[INFO] Existing file in Downloads has a different hash; downloading again: ' + $destCab)
        }
    } catch { }
}
if ($needDownload) {
    $dl = Invoke-DriverDownload -SourcePath $pickedSource -DestPath $destCab
    $line = 'Download result: ' + $dl.Outcome + '; ' + (Format-Bytes $dl.Bytes) + ' of ' + (Format-Bytes $dl.SourceLength) + ' in ' + $dl.DurationSec + ' s; avg ' + $dl.AvgMBps + ' MB/s; pauses(>=1s)=' + @($dl.Pauses).Count + '; max gap ' + $dl.MaxGapSec + ' s'
    if ($dl.Error) { $line += '; ' + $dl.Error }
    $col = 'Green'
    if ($dl.Outcome -ne 'OK') { $col = 'Red'; Add-Err ('Download failed: ' + $dl.Outcome + ' - ' + $dl.Error) }
    elseif (@($dl.Pauses).Count -gt 0) { $col = 'Yellow' }
    Write-Both $line $col
    if ($dl.Outcome -ne 'OK') {
        Write-Both '[HIGH] Could not download the driver cab from the share; stopping.'
        Write-Both ''
        Write-Both '== ERRORS RECORDED =='
        foreach ($e in $script:Errors) { Write-Both ('[ERROR] ' + $e) }
        Write-Both ''
        Write-Both ('Run finished: ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz') + ' (elapsed ' + [int]((Get-Date) - $runStart).TotalSeconds + ' s)')
        Write-Both '== END OF REPORT =='
        Show-Info ('ERROR: ' + $dl.Outcome + ' - ' + $dl.Error) 'Red'
        Show-Info ('Report saved to: ' + $script:ReportPath) 'Red'
        exit 1
    }
}

# Verify cab hash
$cabHash = ''
try { $cabHash = Get-Sha256Hex -Path $destCab } catch { $cabHash = '' }
Write-Both ('Downloaded cab SHA-256: ' + $cabHash)
if ($ExpectedSha256) {
    $exp = $ExpectedSha256.Trim().ToLower()
    if ($cabHash -ne $exp) {
        $msg = 'SHA-256 of downloaded driver cab does not match expected: got ' + $cabHash + ' expected ' + $exp
        Add-Err $msg
        Write-Both ('[ERROR] ' + $msg) 'Red'
        try { Remove-Item -LiteralPath $destCab -Force -ErrorAction SilentlyContinue } catch { }
        Write-Both ''
        Write-Both '== ERRORS RECORDED =='
        foreach ($e in $script:Errors) { Write-Both ('[ERROR] ' + $e) }
        Write-Both ''
        Write-Both ('Run finished: ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz') + ' (elapsed ' + [int]((Get-Date) - $runStart).TotalSeconds + ' s)')
        Write-Both '== END OF REPORT =='
        Show-Info ('ERROR: ' + $msg) 'Red'
        Show-Info ('Report saved to: ' + $script:ReportPath) 'Red'
        exit 1
    } else {
        Write-Both '[OK] Driver cab SHA-256 matches expected.' 'Green'
    }
}

# Extract
$infFiles = @()
$extractDir = Join-Path $env:TEMP ('mediatek-wifi-' + $TargetVersion)
try {
    if (Test-Path -LiteralPath $extractDir) { Remove-Item -LiteralPath $extractDir -Recurse -Force -ErrorAction SilentlyContinue }
    New-Item -ItemType Directory -Path $extractDir -Force -ErrorAction Stop | Out-Null
} catch {
    $msg = 'Could not create temp folder ' + $extractDir + ': ' + (Get-InnerMessage $_)
    Add-Err $msg
    Write-Both ('[ERROR] ' + $msg) 'Red'
}
Write-Both ''
Write-Both ('== Extract cab to ' + $extractDir + ' ==')
$expandOut = ''
if ($script:Errors.Count -eq 0) {
    try {
        $expandOut = (& expand.exe -F:* $destCab $extractDir 2>&1 | ForEach-Object { [string]$_ }) -join [Environment]::NewLine
        Write-Detail $expandOut.TrimEnd()
    } catch { $expandOut = (Get-InnerMessage $_) }
    $infFiles = @(Get-ChildItem -LiteralPath $extractDir -Recurse -Filter '*.inf' -ErrorAction SilentlyContinue)
    if ($infFiles.Count -eq 0) {
        $msg = 'No .inf found after extracting the cab (' + $extractDir + ').'
        Add-Err $msg
        Write-Both ('[ERROR] ' + $msg) 'Red'
    }
}
$infPath = ''
$infVerLine = ''
if ($script:Errors.Count -eq 0) {
    foreach ($inf in @(Get-ChildItem -LiteralPath $extractDir -Recurse -Filter '*.inf' -ErrorAction SilentlyContinue)) {
        $txt = ''
        try { $txt = Get-Content -LiteralPath $inf.FullName -Raw -ErrorAction Stop } catch { }
        if ($txt -match 'VEN_14C3&DEV_(0616|7922)') { $infPath = $inf.FullName; break }
    }
    if (-not $infPath) {
        $infPath = $infFiles[0].FullName
    }
    try {
        $verLine = Select-String -LiteralPath $infPath -Pattern '^\s*DriverVer\s*=' -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($verLine) { $infVerLine = $verLine.Line.Trim() }
    } catch { }
    Write-Both ('Extracted files: ' + @(Get-ChildItem -LiteralPath $extractDir -Recurse -File -ErrorAction SilentlyContinue).Count)
    Write-Both ('INF: ' + $infPath)
    if ($infVerLine) { Write-Both ('INF ' + $infVerLine) }
    if (-not ($infVerLine -match '3\.0?6\.0?0\.1434')) {
        Write-Both '[INFO] INF DriverVer does not show 3.6.0.1434 - check the file carefully.' 'Yellow'
    }
    foreach ($sigFile in @(Get-ChildItem -LiteralPath $extractDir -Filter '*.cat' -ErrorAction SilentlyContinue) + @(Get-ChildItem -LiteralPath $extractDir -Filter 'mtkwl6ex.sys' -ErrorAction SilentlyContinue)) {
        try {
            $sig = Get-AuthenticodeSignature -FilePath $sigFile.FullName -ErrorAction Stop
            Write-Both ('Signature ' + $sigFile.Name + ': ' + $sig.Status + ' (' + $sig.SignerCertificate.Subject + ')')
            if ($sig.Status -ne 'Valid') { Add-Err ('Signature not valid for ' + $sigFile.Name + ': ' + $sig.Status) }
        } catch { Write-Both ('[signature check error] ' + $sigFile.Name + ': ' + (Get-InnerMessage $_)) }
    }
    if ($script:Errors.Count -gt 0) {
        Write-Both '[ERROR] Signature or extraction check failed; not installing.' 'Red'
    }
}

# Hardware ID compatibility check (the INF only supports listed subsystem IDs)
$hwMatchId = ''
if ($script:Errors.Count -eq 0 -and $devBefore.Count -gt 0) {
    $infText = ''
    try { $infText = Get-Content -LiteralPath $infPath -Raw -ErrorAction Stop } catch { }
    $infIds = @()
    try {
        $foundIds = [regex]::Matches($infText, 'PCI\\VEN_14C3&DEV_(?:0616|7922)(?:&SUBSYS_[0-9A-Fa-f]{8})?')
        foreach ($m in $foundIds) {
            $v = $m.Value.ToUpperInvariant()
            if ($infIds -notcontains $v) { $infIds += $v }
        }
    } catch { }
    Write-Both ('Driver INF hardware IDs (VEN_14C3): ' + ($infIds -join '; '))
    foreach ($dev in $devBefore) {
        foreach ($hid in @($dev.HardwareIds)) {
            if (-not $hid) { continue }
            $hn = ($hid -replace '&REV_[0-9A-Fa-f]{2}$', '').ToUpperInvariant()
            if ($infIds -contains $hn) { $hwMatchId = $hid; break }
            foreach ($iid in $infIds) {
                if (($iid -notmatch '&SUBSYS_') -and $hn.StartsWith($iid)) { $hwMatchId = $hid; break }
            }
            if ($hwMatchId) { break }
        }
        if ($hwMatchId) { break }
    }
    if ($hwMatchId) {
        Write-Both ('[OK] Driver package supports this device: ' + $hwMatchId) 'Green'
    } else {
        $allHw = @()
        foreach ($dev in $devBefore) { $allHw += @($dev.HardwareIds) }
        $msg = 'Driver package does not match this device hardware ID (' + ((@($allHw) | Select-Object -Unique) -join '; ') + '). Supported INF IDs: ' + ($infIds -join '; ') + '. Not installing this driver.'
        Add-Err $msg
        Write-Both ('[ERROR] ' + $msg) 'Red'
    }
}

# Install
$installedOk = $false
$verified = $false
$rebootRequired = $false
if ($script:Errors.Count -eq 0) {
    if ($devBefore.Count -eq 0) {
        Write-Both '[INFO] No RZ616 device present on this machine - driver downloaded, verified and extracted but NOT installed.' 'Yellow'
        Write-Both ('Package kept at: ' + $destCab)
    } else {
        Write-Both ''
        Write-Both '== Install driver with pnputil =='
        Write-Both ('Running: pnputil /add-driver "' + $infPath + '" /install')
        $pnpOut = ''
        $pnpCode = -1
        try {
            $outLines = & pnputil.exe /add-driver $infPath /install 2>&1 | ForEach-Object { [string]$_ }
            $pnpCode = $LASTEXITCODE
            $pnpOut = ($outLines -join [Environment]::NewLine).TrimEnd()
            Write-Both $pnpOut
            Write-Both ('pnputil exit code: ' + $pnpCode)
        } catch {
            $pnpOut = (Get-InnerMessage $_)
            Write-Both ('[ERROR] pnputil failed: ' + $pnpOut) 'Red'
            Add-Err ('pnputil failed: ' + $pnpOut)
        }
        if ($pnpCode -eq 0) {
            $installedOk = $true
        } elseif ($pnpCode -eq 3010 -or $pnpCode -eq 1641) {
            $installedOk = $true
            $rebootRequired = $true
            Write-Both ('[OK] pnputil exit code ' + $pnpCode + ' = success, Windows needs a reboot to finish installing the driver.') 'Green'
        } elseif ($script:Errors.Count -eq 0) {
            Add-Err ('pnputil returned exit code ' + $pnpCode)
        }
    }
}

# Verify after install
$devAfter = @()
if ($script:Errors.Count -eq 0 -and $devBefore.Count -gt 0 -and (-not $rebootRequired)) {
    Start-Sleep -Seconds 2
    $devAfter = @(Get-Rz616Info)
    Write-Both ''
    Write-Both '== RZ616 device after update =='
    foreach ($d in $devAfter) {
        Write-Both ('Device: ' + $d.FriendlyName + ' | Status=' + $d.Status + ' | DriverVersion=' + $d.DriverVersion)
        if (@($d.HardwareIds).Count -gt 0) { Write-Both ('Hardware IDs: ' + (@($d.HardwareIds) -join '; ')) }
        Show-Info ('  RZ616 after: ' + $d.FriendlyName + ' | Status=' + $d.Status + ' | Driver ' + $d.DriverVersion)
    }
    $afterVersion = ''
    if ($devAfter.Count -gt 0) { $afterVersion = [string]$devAfter[0].DriverVersion }
    if ($afterVersion -eq $TargetVersion) {
        Write-Both ('[OK] RZ616 driver is now ' + $TargetVersion + '.') 'Green'
        $verified = $true
    } else {
        Write-Both ('[INFO] Active driver version shows ' + $afterVersion + ' (target ' + $TargetVersion + '). The new driver is installed; if Windows still uses the old one, reboot and check Device Manager -> RZ616 -> Driver.') 'Yellow'
        $verified = $false
    }
}

# Cleanup temp extracted files
try { if ($extractDir -and (Test-Path -LiteralPath $extractDir)) { Remove-Item -LiteralPath $extractDir -Recurse -Force -ErrorAction SilentlyContinue } } catch { }

# Summary
Write-Both ''
Write-Both ('=' * 78)
Write-Both '== SUMMARY =='
Write-Both ('=' * 78)
if ($script:Errors.Count -eq 0) {
    if ($devBefore.Count -eq 0) {
        Write-Both ('[OK] Driver ' + $TargetVersion + ' downloaded to ' + $destCab + ' (hash matched), extracted and verified; no RZ616 device present so nothing was installed.') 'Green'
        $exitCode = 0
    } elseif ($installedOk) {
        if ($rebootRequired) {
            Write-Both ('[OK] Driver ' + $TargetVersion + ' installed (package added; Windows reports a reboot is required to finish). Reboot Windows, then check Device Manager -> RZ616 Wi-Fi 6E -> Driver, or run Update-WiFi-Driver.bat again. Downloaded cab: ' + $destCab) 'Green'
        } elseif ($verified) {
            Write-Both ('[OK] Wi-Fi driver updated to ' + $TargetVersion + '. Downloaded cab: ' + $destCab) 'Green'
        } else {
            Write-Both ('[WARN] Driver package installed; active version may update after a reboot. Downloaded cab: ' + $destCab) 'Yellow'
        }
        $exitCode = 0
    } else {
        $exitCode = 0
    }
    Write-Both ''
    Write-Both '== ERRORS RECORDED =='
    Write-Both 'No errors recorded.'
} else {
    Write-Both ('[HIGH] Update failed with ' + $script:Errors.Count + ' error(s); see ERRORS RECORDED below.') 'Red'
    Write-Both ''
    Write-Both '== ERRORS RECORDED =='
    foreach ($e in $script:Errors) { Write-Both ('[ERROR] ' + $e) }
    $exitCode = 1
}
Write-Both ''
Write-Both ('Run finished: ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz') + ' (elapsed ' + [int]((Get-Date) - $runStart).TotalSeconds + ' s)')
Write-Both '== END OF REPORT =='
Show-Info ''
Show-Info ('Report saved to: ' + $script:ReportPath) 'Green'
Show-Info 'Copy that update-wifi-report-*.txt file back for review.'
exit $exitCode
