#requires -Version 5.1
<#
.SYNOPSIS
  test2 - download Z:\software\CinebenchR23.zip from the network share into this
  machine's Downloads folder while monitoring live progress and logging errors.

.DESCRIPTION
  Portable, read-only for the source. Copies the source file (default
  Z:\software\CinebenchR23.zip, fallback \\dirty1\share\software\CinebenchR23.zip) to
  the real Downloads folder (default <profile>\Downloads\CinebenchR23.zip) and KEEPS
  it there on success. While it runs it writes progress every second to the console
  and to the report (percent, MB done, current and average MB/s), flags PAUSE (>= 1 s
  without data), STALL (no data for -StallSeconds; aborts and deletes the partial
  file), TIME_LIMIT and errors immediately, records WLAN events during each attempt,
  and checks the copied file's SHA-256. On failure it retries up to -Attempts times.
  If a complete matching file is already in Downloads it says so and does nothing.

.PARAMETER Source
  Source file to copy. Default: Z:\software\CinebenchR23.zip (falls back to
  \\dirty1\share\software\CinebenchR23.zip when Z: is not available).

.PARAMETER Dest
  Destination file or folder (default: the real Downloads folder +
  \CinebenchR23.zip). A partial file is removed after a failed attempt.

.PARAMETER Attempts
  Number of download attempts before giving up (default 3); stops early on success.

.PARAMETER StallSeconds
  Abort an attempt as STALLED if no data arrives for this many seconds (default 6).

.PARAMETER MaxSecondsPerCopy
  Stop an attempt after this many seconds even if data is still arriving (default 300; 0 = no limit).

.PARAMETER BufferKB
  Copy buffer size in KB (default 256).

.PARAMETER ExpectedSha256
  Expected SHA-256 of the source file. Default is the known hash of CinebenchR23.zip;
  pass an empty string to skip the hash check.

.PARAMETER OutputDirectory
  Folder for the report. Default: script folder, then current folder, then TEMP, then profile.
#>
[CmdletBinding()]
param(
    [string]$Source = '',
    [string]$Dest = '',
    [int]$Attempts = 3,
    [int]$StallSeconds = 6,
    [int]$MaxSecondsPerCopy = 300,
    [int]$BufferKB = 256,
    [string]$ExpectedSha256 = 'fff6d34b8f696de64a534fc9f0788ec1e9f1bda880a88aed92df8b96d1797c42',
    [string]$OutputDirectory = ''
)

$ErrorActionPreference = 'Continue'
$ProgressPreference = 'SilentlyContinue'

if ($Attempts -lt 1) { $Attempts = 1 }
if ($StallSeconds -lt 2) { $StallSeconds = 2 }
if ($MaxSecondsPerCopy -lt 0) { $MaxSecondsPerCopy = 0 }
if ($BufferKB -lt 4) { $BufferKB = 64 }
if ($BufferKB -gt 8192) { $BufferKB = 8192 }

$defaultSource = 'Z:\software\CinebenchR23.zip'
$uncSource = '\\dirty1\share\software\CinebenchR23.zip'

# ---------------------------------------------------------------------------
# Report file (portable: next to the script, else current folder, else TEMP)
# ---------------------------------------------------------------------------
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$hostTag = 'unknown'
if ($env:COMPUTERNAME) { $hostTag = $env:COMPUTERNAME }
$hostTag = ($hostTag -replace '[^A-Za-z0-9._-]', '_')
$reportName = 'test2-report-' + $hostTag + '-' + $stamp + '.txt'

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
    } catch {
        return $null
    }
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

function Write-Table {
    param($Items, [int]$Width = 220)
    $arr = @($Items)
    if ($arr.Count -eq 0) { Write-Detail '(none)'; return }
    try {
        $t = ($arr | Format-Table -AutoSize | Out-String -Width $Width).TrimEnd()
    } catch {
        $t = ($arr | Out-String -Width $Width).TrimEnd()
    }
    if ([string]::IsNullOrWhiteSpace($t)) { Write-Detail '(none)' } else { Write-Detail $t }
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

function Get-WlanEventsBetween {
    param([datetime]$Start, [datetime]$End)
    $list = New-Object System.Collections.Generic.List[object]
    try {
        $sys = @(Get-WinEvent -FilterHashtable @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-WLAN-AutoConfig'; StartTime = $Start; EndTime = $End } -ErrorAction Stop -MaxEvents 100)
        foreach ($e in $sys) { $list.Add($e) }
    } catch { }
    try {
        $op = @(Get-WinEvent -FilterHashtable @{ LogName = 'Microsoft-Windows-WLAN-AutoConfig/Operational'; StartTime = $Start; EndTime = $End } -ErrorAction Stop -MaxEvents 100)
        foreach ($e in $op) { $list.Add($e) }
    } catch { }
    return @($list | Sort-Object TimeCreated)
}

function Describe-WlanEvent {
    param($Event)
    $id = [int]$Event.Id
    $meaning = ''
    if ($id -eq 10002) { $meaning = ' WLAN Extensibility Module STOPPED' }
    elseif ($id -eq 10001) { $meaning = ' WLAN Extensibility Module started' }
    elseif ($id -eq 8001) { $meaning = ' connected' }
    elseif ($id -eq 8002) { $meaning = ' connect failed' }
    elseif ($id -eq 8003) { $meaning = ' disconnected' }
    $msg = ''
    try { $msg = [string]$Event.Message } catch { }
    $msg = ($msg -replace '\s+', ' ').Trim()
    if ($msg.Length -gt 140) { $msg = $msg.Substring(0, 140) + '...' }
    return ($Event.TimeCreated.ToString('HH:mm:ss') + '  ' + $Event.ProviderName + ' [' + $id + ']' + $meaning + '  ' + $msg)
}

function Invoke-CopyAttempt {
    param([string]$SourcePath, [string]$DestPath, [int]$StallSeconds, [int]$MaxSeconds, [int]$BufferKB, [double]$PauseSeconds = 1.0)
    $bufferSize = $BufferKB * 1024
    Write-Both ''
    Write-Both ('--- Download: ' + $SourcePath + ' -> ' + $DestPath + ' ---')

    $outcome = 'ERROR'
    $errorText = ''
    $totalBytes = [int64]0
    $sourceLength = [int64]0
    $pauses = New-Object System.Collections.Generic.List[object]
    $buckets = @{}
    $maxGap = 0.0
    $durationSec = 0.0
    $copyStart = Get-Date
    $copyEnd = $copyStart
    $firstByteSec = -1.0
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    $srcStream = $null
    $dstStream = $null
    $cts = $null
    try {
        $fi = Get-Item -LiteralPath $SourcePath -ErrorAction Stop
        $sourceLength = [int64]$fi.Length
        Write-Detail ('Source: ' + $fi.FullName + '; ' + (Format-Bytes $sourceLength) + ' (' + $sourceLength + ' bytes); modified ' + $fi.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'))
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
        $lastProgressPrint = -10.0
        $lastPrintBytes = [int64]0
        $lastPrintTime = 0.0
        $gotFirst = $false
        $stallMs = $StallSeconds * 1000
        $maxMs = $MaxSeconds * 1000
        while ($true) {
            $finished = $false
            $readError = $null
            $task = $null
            try {
                $task = $srcStream.ReadAsync($buffer, 0, $buffer.Length, $cts.Token)
                $finished = $task.Wait($stallMs)
            } catch {
                $readError = $_
            }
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
                Write-Both ('  !! STALL: no data for ' + [math]::Round($gapNow, 1) + ' s at t=' + [math]::Round($now, 1) + ' s; aborting copy') 'Red'
                try { $cts.Cancel() } catch { }
                break
            }
            $n = 0
            try {
                $n = $task.Result
            } catch {
                $outcome = 'ERROR'
                $errorText = ('read error: ' + (Get-InnerMessage $_))
                Write-Both ('  !! ERROR: ' + $errorText) 'Red'
                break
            }
            $now = $sw.Elapsed.TotalSeconds
            if ($n -le 0) {
                $outcome = 'OK'
                break
            }
            $gap = $now - $lastData
            if (-not $gotFirst) {
                $gotFirst = $true
                $firstByteSec = $now
                Write-Detail ('First data at ' + [math]::Round($now, 2) + ' s')
            } else {
                if ($gap -gt $maxGap) { $maxGap = $gap }
                if ($gap -ge $PauseSeconds) {
                    $pauses.Add([pscustomobject]@{ AtSec = [math]::Round($lastData, 1); Seconds = [math]::Round($gap, 1); TotalBytes = $totalBytes })
                    Write-Both ('  !! PAUSE: ' + [math]::Round($gap, 1) + ' s without data at t=' + [math]::Round($lastData, 1) + ' s (' + (Format-Bytes $totalBytes) + ' so far)') 'Yellow'
                }
            }
            $lastData = $now
            $totalBytes += $n
            try {
                $dstStream.Write($buffer, 0, $n)
            } catch {
                $outcome = 'WRITE_ERROR'
                $errorText = ('write error: ' + (Get-InnerMessage $_))
                Write-Both ('  !! WRITE ERROR: ' + $errorText) 'Red'
                break
            }
            $sec = [int][math]::Floor($now)
            if ($buckets.ContainsKey($sec)) { $buckets[$sec] = [int64]$buckets[$sec] + [int64]$n } else { $buckets[$sec] = [int64]$n }
            if (($now - $lastProgressPrint) -ge 1.0) {
                $lastProgressPrint = $now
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
                Write-Both ('  !! TIME_LIMIT: ' + $errorText + ' (got ' + (Format-Bytes $totalBytes) + ')') 'Yellow'
                try { $cts.Cancel() } catch { }
                break
            }
        }
        if ($outcome -eq 'OK') {
            try { $dstStream.Flush($true) } catch { }
            if ($sourceLength -ge 0 -and $totalBytes -ne $sourceLength) {
                $outcome = 'TRUNCATED'
                $errorText = ('copied ' + (Format-Bytes $totalBytes) + ' of ' + (Format-Bytes $sourceLength))
            }
        }
    } catch {
        $outcome = 'ERROR'
        $errorText = (Get-InnerMessage $_)
        Write-Both ('  !! ERROR: ' + $errorText) 'Red'
    } finally {
        $sw.Stop()
        $durationSec = $sw.Elapsed.TotalSeconds
        $copyEnd = Get-Date
        try { if ($cts) { $cts.Cancel() } } catch { }
        try { if ($dstStream) { $dstStream.Dispose() } } catch { }
        try { if ($srcStream) { $srcStream.Dispose() } } catch { }
        try { if ($cts) { $cts.Dispose() } } catch { }
    }
    $avg = 0.0
    if ($durationSec -gt 0) { $avg = [math]::Round(($totalBytes / 1MB) / $durationSec, 2) }
    $timeline = @()
    if ($buckets.Count -gt 0) {
        $maxSec = [int](($buckets.Keys | Measure-Object -Maximum).Maximum)
        for ($s = 0; $s -le $maxSec; $s++) {
            $b = [int64]0
            if ($buckets.ContainsKey($s)) { $b = [int64]$buckets[$s] }
            $timeline += [pscustomobject]@{ Second = $s; Bytes = $b; MBps = [math]::Round(($b / 1MB), 2) }
        }
    }
    $destHash = ''
    if ($outcome -eq 'OK') {
        try { $destHash = Get-Sha256Hex -Path $DestPath } catch { $destHash = ''; Write-Detail ('[hash error] ' + (Get-InnerMessage $_)) }
    }
    if ($outcome -ne 'OK') {
        try {
            if (Test-Path -LiteralPath $DestPath) {
                Remove-Item -LiteralPath $DestPath -Force -ErrorAction SilentlyContinue
                Write-Detail 'Partial destination file removed after the failed attempt.'
            }
        } catch { }
    }
    return [pscustomobject]@{
        Source = $SourcePath; Destination = $DestPath; Outcome = $outcome; Bytes = $totalBytes; SourceLength = $sourceLength
        DurationSec = [math]::Round($durationSec, 2); FirstByteSec = [math]::Round($firstByteSec, 2); AvgMBps = $avg
        Pauses = @($pauses.ToArray()); MaxGapSec = [math]::Round($maxGap, 2); Error = $errorText
        DestSha256 = $destHash; StartTime = $copyStart; EndTime = $copyEnd; Timeline = $timeline
        WlanEvents = @(); HashMatch = $null; ExpectedSha256 = ''
    }
}

# ---------------------------------------------------------------------------
# Run header
# ---------------------------------------------------------------------------
$runStart = Get-Date
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

$sourceCandidates = @()
if (-not [string]::IsNullOrWhiteSpace($Source)) { $sourceCandidates += $Source }
else { $sourceCandidates += $defaultSource; $sourceCandidates += $uncSource }
$pickedSource = $sourceCandidates[0]
foreach ($c in $sourceCandidates) {
    if (Test-Path -LiteralPath $c -PathType Leaf) { $pickedSource = $c; break }
}
try {
    $rp = Resolve-Path -LiteralPath $pickedSource -ErrorAction Stop
    if ($rp) { $pickedSource = $rp.Path }
} catch { }
$fileName = [System.IO.Path]::GetFileName(($pickedSource -replace '/', '\').TrimEnd('\'))
if ([string]::IsNullOrWhiteSpace($fileName)) { $fileName = 'CinebenchR23.zip' }
$sourceExists = $false
$sourceLength = 0
try {
    $sfi = Get-Item -LiteralPath $pickedSource -ErrorAction Stop
    $sourceExists = $true
    $sourceLength = [int64]$sfi.Length
} catch { }

$downloadsDir = Get-DownloadsFolder
$destPath = $Dest
if ([string]::IsNullOrWhiteSpace($destPath)) {
    $destPath = Join-Path $downloadsDir $fileName
} elseif (Test-Path -LiteralPath $destPath -PathType Container) {
    $destPath = Join-Path $destPath $fileName
} elseif ($destPath.EndsWith('\') -or $destPath.EndsWith('/')) {
    $destPath = Join-Path $destPath $fileName
}
try { $destPath = [System.IO.Path]::GetFullPath($destPath) } catch { }

Write-Both 'test2 - download CinebenchR23.zip into Downloads with live progress'
Write-Both ('=' * 78)
Write-Both ('Generated   : ' + $runStart.ToString('yyyy-MM-dd HH:mm:ss zzz'))
Write-Both ('Computer    : ' + $env:COMPUTERNAME + '   User: ' + $env:USERNAME + '   Administrator: ' + $isAdmin)
Write-Both ('PowerShell  : ' + $PSVersionTable.PSVersion.ToString())
Write-Both ('Source      : ' + $pickedSource + '   exists=' + $sourceExists + '   bytes=' + $sourceLength)
Write-Both ('Destination : ' + $destPath)
Write-Both ('Settings    : Attempts=' + $Attempts + ' StallSeconds=' + $StallSeconds + ' MaxSecondsPerCopy=' + $MaxSecondsPerCopy + ' BufferKB=' + $BufferKB)
Write-Both ('ExpectedSHA : ' + $ExpectedSha256)
Write-Both ('Report file : ' + $script:ReportPath)
Write-Both ''
Write-Both 'This run does not change network settings. It downloads the source file into the destination, keeps it on success, and writes this report.'

Show-Info ('test2 starting on ' + $env:COMPUTERNAME + ' (admin=' + $isAdmin + ')') 'Cyan'
Show-Info ('Downloading ' + $pickedSource + ' -> ' + $destPath)

# ---------------------------------------------------------------------------
# Active network link snapshot
# ---------------------------------------------------------------------------
$activeIsWifi = $false
$activeAdapterName = ''
$activeAdapterDesc = ''
$activeStatsBefore = $null
Write-Both ''
Write-Both '== Active network link =='
Write-Both ('=' * 78)
Show-Info ''
Show-Info '== Active network link ==' 'Cyan'
try {
    $routes = @()
    foreach ($r in @(Get-NetRoute -AddressFamily IPv4 -DestinationPrefix '0.0.0.0/0' -ErrorAction SilentlyContinue)) {
        $im = 0
        try { $im = [int](Get-NetIPInterface -InterfaceIndex $r.InterfaceIndex -AddressFamily IPv4 -ErrorAction Stop).InterfaceMetric } catch { }
        $routes += [pscustomobject]@{ ifIndex = $r.InterfaceIndex; Alias = $r.InterfaceAlias; NextHop = $r.NextHop; Effective = ([int]$r.RouteMetric + $im) }
    }
    $best = @($routes | Sort-Object Effective | Select-Object -First 1)
    if ($best.Count -gt 0) {
        $ad = Get-NetAdapter -InterfaceIndex $best[0].ifIndex -ErrorAction Stop
        $activeAdapterName = $ad.Name
        $activeAdapterDesc = $ad.InterfaceDescription
        $dd = ''
        try { if ($ad.DriverDate) { $dd = $ad.DriverDate.ToString('yyyy-MM-dd') } } catch { }
        $activeIsWifi = (([string]$ad.NdisPhysicalMedium -eq '9') -or ([string]$ad.PhysicalMediaType -match '802\.11|Wireless|Native') -or ([string]$ad.InterfaceDescription -match 'Wi-?Fi|Wireless|WLAN|802\.11') -or ([string]$ad.Name -match 'Wi-?Fi|WLAN'))
        $linkType = 'Ethernet/other'
        if ($activeIsWifi) { $linkType = 'Wi-Fi' }
        $line = 'Active link: ' + $linkType + ' | ' + $ad.Name + ' | ' + $ad.InterfaceDescription + ' | ' + $ad.Status + ' | ' + $ad.LinkSpeed + ' | ifIndex ' + $ad.ifIndex + ' | driver ' + $ad.DriverProvider + ' ' + $ad.DriverVersion + ' (' + $dd + ') | gateway ' + $best[0].NextHop
        Write-Both $line
        Show-Info ('  ' + $line)
        try {
            $str = @(Get-NetIPAddress -InterfaceIndex $ad.ifIndex -AddressFamily IPv4 -ErrorAction Stop | Where-Object { $_.IPAddress -notlike '169.254.*' } | Select-Object -First 1)
            if ($str.Count -gt 0) {
                $ipline = 'IPv4: ' + $str[0].IPAddress + '/' + $str[0].PrefixLength + '; interface metric ' + ((Get-NetIPInterface -InterfaceIndex $ad.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue).InterfaceMetric)
                Write-Both $ipline
            }
        } catch { }
    } else {
        Write-Both 'No IPv4 default route found.'
        Show-Info '  No IPv4 default route found.' 'Yellow'
    }
} catch {
    Write-Both ('[active link query error] ' + (Get-InnerMessage $_))
}

if ($activeIsWifi) {
    try {
        $wlanOut = & netsh.exe wlan show interfaces 2>&1 | ForEach-Object { [string]$_ }
        $wlanText = ($wlanOut -join [Environment]::NewLine).TrimEnd()
        $signal = $null
        foreach ($line in ($wlanText -split "`r?`n")) {
            if ($line -match '^\s*Signal\s*:\s*(\d+)%') { $signal = [int]$Matches[1] }
        }
        if ($null -eq $signal) {
            foreach ($line in ($wlanText -split "`r?`n")) {
                if ($line -match '^\s*[^:]+:\s*(\d{1,3})\s*%\s*$') {
                    $v = [int]$Matches[1]
                    if ($v -ge 0 -and $v -le 100) { $signal = $v; break }
                }
            }
        }
        if ($null -ne $signal) {
            Write-Both ('Wi-Fi signal: ' + $signal + '%')
            Show-Info ('  Wi-Fi signal: ' + $signal + '%')
        } else {
            Write-Both 'Wi-Fi signal: unavailable (netsh wlan is blocked without Location permission on this Windows build).'
            Write-Both ('netsh wlan output: ' + (($wlanText -replace '\s+', ' ').Trim()))
            Show-Info '  Wi-Fi signal: unavailable (Location permission needed for netsh wlan).'
        }
    } catch { Write-Both ('[netsh wlan error] ' + (Get-InnerMessage $_)) }
}

try {
    $ts = @(Get-NetAdapter -ErrorAction SilentlyContinue | Where-Object { $_.Name -match 'Tailscale|WireGuard|VPN' -or $_.InterfaceDescription -match 'Tailscale|WireGuard|TAP-Windows|VPN' })
    if ($ts.Count -gt 0) {
        foreach ($t in $ts) {
            Write-Both ('Virtual adapter: ' + $t.Name + ' | ' + $t.InterfaceDescription + ' | ' + $t.Status + ' | ' + $t.LinkSpeed)
            Show-Info ('  Virtual adapter: ' + $t.Name + ' (' + $t.Status + ')')
        }
    }
} catch { }

if ($activeAdapterName) {
    try { $activeStatsBefore = Get-NetAdapterStatistics -Name $activeAdapterName -ErrorAction Stop } catch { }
}

# ---------------------------------------------------------------------------
# Download attempts
# ---------------------------------------------------------------------------
$results = @()

$alreadyGood = $false
if ($sourceExists -and (Test-Path -LiteralPath $destPath -PathType Leaf)) {
    try {
        $exItem = Get-Item -LiteralPath $destPath -ErrorAction Stop
        if ([int64]$exItem.Length -eq $sourceLength) {
            $exHash = Get-Sha256Hex -Path $destPath
            if ((-not $ExpectedSha256) -or ($exHash -eq $ExpectedSha256.Trim().ToLower())) {
                $alreadyGood = $true
                Write-Both ''
                Write-Both ('[OK] File already in Downloads and verified: ' + $destPath + ' (' + (Format-Bytes $sourceLength) + ', SHA-256 ' + $exHash + ')') 'Green'
                Show-Info ('  Already downloaded and verified: ' + $destPath) 'Green'
            }
        }
    } catch { }
}
if ($alreadyGood) {
    Write-Both ''
    Write-Both ('Run finished: ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz') + ' (elapsed ' + [int]((Get-Date) - $runStart).TotalSeconds + ' s)')
    Write-Both '== END OF REPORT =='
    Show-Info ''
    Show-Info ('Report saved to: ' + $script:ReportPath) 'Green'
    Show-Info 'Copy that test2-report-*.txt file back for review.'
    exit 0
}

for ($i = 1; $i -le $Attempts; $i++) {
    Show-Info ''
    Show-Info ('== Attempt ' + $i + ' of ' + $Attempts + ' ==') 'Cyan'
    Write-Both ''
    Write-Both ('== Attempt ' + $i + ' of ' + $Attempts + ' ==')
    $res = Invoke-CopyAttempt -SourcePath $pickedSource -DestPath $destPath -StallSeconds $StallSeconds -MaxSeconds $MaxSecondsPerCopy -BufferKB $BufferKB
    $res | Add-Member -NotePropertyName AttemptNumber -NotePropertyValue $i -Force
    $wStart = $res.StartTime.AddSeconds(-2)
    $wEnd = (Get-Date).AddSeconds(3)
    $wlanEvents = @(Get-WlanEventsBetween -Start $wStart -End $wEnd)
    $res.WlanEvents = @($wlanEvents)
    $res.ExpectedSha256 = ''
    $res.HashMatch = $null
    if ($res.Outcome -eq 'OK' -and $ExpectedSha256) {
        $res.ExpectedSha256 = $ExpectedSha256.Trim().ToLower()
        $res.HashMatch = ($res.DestSha256 -eq $res.ExpectedSha256)
    }

    Write-Detail ''
    Write-Detail 'Timeline (second:MB/s):'
    if (@($res.Timeline).Count -eq 0) {
        Write-Detail '(no data copied)'
    } else {
        $parts = @()
        foreach ($t in $res.Timeline) { $parts += ([string]$t.Second + ':' + $t.MBps.ToString('0.00')) }
        Write-Detail ($parts -join '  ')
    }
    foreach ($p in @($res.Pauses)) {
        Write-Detail ('  pause at t=' + $p.AtSec + ' s for ' + $p.Seconds + ' s (at ' + (Format-Bytes $p.TotalBytes) + ')')
    }
    if ($wlanEvents.Count -gt 0) {
        Write-Detail 'WLAN events during this copy window:'
        foreach ($we in $wlanEvents) { Write-Detail ('  ' + (Describe-WlanEvent $we)) }
    } else {
        Write-Detail 'WLAN events during this copy window: (none)'
    }

    $line = 'Attempt ' + $i + ' result: ' + $res.Outcome + '; ' + (Format-Bytes $res.Bytes) + ' of ' + (Format-Bytes $res.SourceLength) + ' in ' + $res.DurationSec + ' s; avg ' + $res.AvgMBps + ' MB/s; pauses(>=1s)=' + @($res.Pauses).Count + '; max gap ' + $res.MaxGapSec + ' s'
    if ($res.Error) { $line += '; ' + $res.Error }
    $col = 'Green'
    if ($res.Outcome -ne 'OK') { $col = 'Red' }
    elseif (@($res.Pauses).Count -gt 0) { $col = 'Yellow' }
    Write-Both $line $col
    if ($wlanEvents.Count -gt 0) {
        foreach ($we in $wlanEvents) { Write-Both ('  WLAN event: ' + (Describe-WlanEvent $we)) 'Yellow' }
    }
    if ($res.Outcome -eq 'OK') {
        Write-Both ('  SHA-256 of downloaded file: ' + $res.DestSha256)
        if ($res.ExpectedSha256) {
            $hcol = 'Red'
            if ($res.HashMatch) { $hcol = 'Green' }
            Write-Both ('  SHA-256 matches expected: ' + $res.HashMatch) $hcol
        }
        if ($res.ExpectedSha256 -and (-not $res.HashMatch)) {
            $res.Outcome = 'HASH_MISMATCH'
            $res.Error = ('SHA-256 mismatch: got ' + $res.DestSha256 + ' expected ' + $res.ExpectedSha256 + '; bad file deleted')
            Write-Both ('  !! ERROR: ' + $res.Error) 'Red'
            try { Remove-Item -LiteralPath $res.Destination -Force -ErrorAction SilentlyContinue } catch { }
        } else {
            Write-Both ('  File saved to: ' + $res.Destination) 'Green'
            Show-Info ('  Downloaded and verified: ' + $res.Destination) 'Green'
        }
    }
    $results += $res
    if ($res.Outcome -eq 'OK') { break }
    if ($i -lt $Attempts) {
        Write-Both ('Attempt ' + $i + ' failed (' + $res.Outcome + '); retrying in 2 s...') 'Yellow'
        Show-Info ('  Attempt ' + $i + ' failed (' + $res.Outcome + '); retrying in 2 s...') 'Yellow'
        Start-Sleep -Seconds 2
    }
}

# NIC counter delta on active adapter during the whole run
if ($activeAdapterName -and $activeStatsBefore) {
    try {
        $after = Get-NetAdapterStatistics -Name $activeAdapterName -ErrorAction Stop
        $recvMB = [math]::Round((([double]$after.ReceivedBytes - [double]$activeStatsBefore.ReceivedBytes) / 1MB), 2)
        $rd = [int64]$after.ReceivedDiscardedPackets - [int64]$activeStatsBefore.ReceivedDiscardedPackets
        $re = [int64]$after.ReceivedPacketErrors - [int64]$activeStatsBefore.ReceivedPacketErrors
        $sd = [int64]$after.OutboundDiscardedPackets - [int64]$activeStatsBefore.OutboundDiscardedPackets
        $se = [int64]$after.OutboundPacketErrors - [int64]$activeStatsBefore.OutboundPacketErrors
        Write-Both ''
        Write-Both ('Active adapter counters during run (' + $activeAdapterName + '): received ' + $recvMB + ' MB; discarded recv/send ' + $rd + '/' + $sd + '; errors recv/send ' + $re + '/' + $se)
        Show-Info ('  Adapter ' + $activeAdapterName + ' deltas: ' + $recvMB + ' MB received; discarded ' + $rd + '/' + $sd + '; errors ' + $re + '/' + $se)
    } catch { }
}

# ---------------------------------------------------------------------------
# Summary
# ---------------------------------------------------------------------------
Write-Both ''
Write-Both ('=' * 78)
Write-Both '== SUMMARY =='
Write-Both ('=' * 78)
Show-Info ''
Show-Info '== SUMMARY ==' 'Cyan'
$failed = @($results | Where-Object { $_.Outcome -ne 'OK' })
$succeeded = @($results | Where-Object { $_.Outcome -eq 'OK' })
$paused = @($succeeded | Where-Object { @($_.Pauses).Count -gt 0 })

if (-not $sourceExists) {
    $line = '[HIGH] Source file not found: ' + $pickedSource + ' - is the share Z: mapped or \\dirty1\share reachable on this machine?'
    Write-Both $line 'Red'
}
if ($succeeded.Count -gt 0) {
    $last = $succeeded[$succeeded.Count - 1]
    if ($paused.Count -gt 0) {
        foreach ($p in $paused) {
            $line = '[WARN] Download completed but stuttered: ' + @($p.Pauses).Count + ' pause(s) >= 1 s; max gap ' + $p.MaxGapSec + ' s; avg ' + $p.AvgMBps + ' MB/s; file saved to: ' + $p.Destination
            Write-Both $line 'Yellow'
        }
    } else {
        Write-Both ('[OK] Download complete: ' + (Format-Bytes $last.Bytes) + ' in ' + $last.DurationSec + ' s (avg ' + $last.AvgMBps + ' MB/s), no pause >= 1 s. File saved to: ' + $last.Destination) 'Green'
    }
    if ($ExpectedSha256 -and $last.HashMatch) {
        Write-Both ('[OK] Downloaded file SHA-256 matches the expected CinebenchR23.zip hash: ' + $last.DestSha256) 'Green'
    }
} else {
    if ($failed.Count -gt 0) {
        Write-Both ('[HIGH] Download did not complete after ' + $failed.Count + ' attempt(s); the partial file was removed and nothing was saved to ' + (Split-Path -Parent $destPath) + '.') 'Red'
    } elseif ($sourceExists) {
        Write-Both '[WARN] No download attempt completed.' 'Yellow'
    }
    foreach ($f in $failed) {
        Write-Both ('[HIGH] Attempt ' + $f.AttemptNumber + ' failed: ' + $f.Outcome + ' after ' + (Format-Bytes $f.Bytes) + ' of ' + (Format-Bytes $f.SourceLength) + ' in ' + $f.DurationSec + ' s; pauses: ' + @($f.Pauses).Count + '; ' + $f.Error) 'Red'
    }
}

Write-Both ''
Write-Both '== ERRORS RECORDED =='
if ($failed.Count -gt 0) {
    foreach ($f in $failed) {
        $ts = ''
        try { $ts = $f.EndTime.ToString('yyyy-MM-dd HH:mm:ss') } catch { }
        Write-Both ('[ERROR] ' + $ts + '  attempt ' + $f.AttemptNumber + '  outcome=' + $f.Outcome + '  copied=' + $f.Bytes + ' bytes  ' + $f.Error)
    }
} else {
    Write-Both 'No errors recorded.'
}

# WLAN events during failed/paused attempts
$problemWindows = @($results | Where-Object { $_.Outcome -ne 'OK' -or @($_.Pauses).Count -gt 0 })
$allWlan = @()
foreach ($pw in $problemWindows) { foreach ($we in @($pw.WlanEvents)) { $allWlan += $we } }
if ($allWlan.Count -gt 0) {
    foreach ($we in ($allWlan | Sort-Object TimeCreated -Unique)) {
        $d = Describe-WlanEvent $we
        $lvl = 'WARN'
        if ([int]$we.Id -eq 10002 -or [int]$we.Id -eq 8002 -or [int]$we.Id -eq 8003) { $lvl = 'HIGH' }
        Write-Both ('[' + $lvl + '] WLAN event in a failed/paused copy window: ' + $d) 'Yellow'
    }
    Write-Both '[INFO] A WLAN Extensibility Module stop (10002) or Wi-Fi connect/disconnect event around a failed copy points at the MediaTek Wi-Fi driver/radio.' 'Yellow'
} elseif ($problemWindows.Count -gt 0) {
    Write-Both '[INFO] No WLAN AutoConfig events occurred during the failed/paused copy windows.'
}

if ($activeIsWifi) {
    Write-Both ('[INFO] This run used Wi-Fi (' + $activeAdapterDesc + '). For comparison, plug in an Ethernet cable, make sure it becomes the active route, and run test2.bat again.')
} elseif ($activeAdapterName) {
    Write-Both ('[INFO] This run used ' + $activeAdapterName + ' (' + $activeAdapterDesc + '), not Wi-Fi.')
} else {
    Write-Both '[INFO] Could not determine the active adapter type.'
}
Write-Both '[NEXT] If the download failed: copy test2-report-*.txt back for review; try again during the failure; compare over Ethernet; update the MediaTek RZ616 Wi-Fi driver to a version newer than 3.4.0.1063 (MediaTek_WLAN(v3.4.0.1063).zip on the share is the same installed version); test with Tailscale disconnected if it is running.'

Write-Both ''
Write-Both ('Run finished: ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz') + ' (elapsed ' + [int]((Get-Date) - $runStart).TotalSeconds + ' s)')
Write-Both '== END OF REPORT =='
Show-Info ''
Show-Info ('Report saved to: ' + $script:ReportPath) 'Green'
Show-Info 'Copy that test2-report-*.txt file back for review.'
exit 0
