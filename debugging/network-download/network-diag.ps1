#requires -Version 5.1
<#
.SYNOPSIS
  Read-only Windows network download / stall / timeout diagnostic.

.DESCRIPTION
  Collects adapter, driver, Wi-Fi, route, proxy, DNS, MTU, ping, TCP-connect,
  download-timeline, NIC counter, TCP retransmission and System event log data,
  then writes a plain-text report next to the script (network-diag-report-*.txt).
  Nothing is changed on the machine. The only network traffic is small pings,
  DNS lookups, TCP connection tests and up to -Attempts downloads of -SizeMB
  from the test URL (default: speed.cloudflare.com) or your own -Url.

.PARAMETER Url
  Download URL to test. Default: https://speed.cloudflare.com/__down?bytes=<SizeMB>
  Pass the URL that actually fails for you for the most useful result.

.PARAMETER SizeMB
  Size in MB requested from the default Cloudflare test URL (default 50; capped
  at 50 because larger requests to this public test file return HTTP 403).

.PARAMETER Attempts
  Number of download attempts (default 3).

.PARAMETER MaxSecondsPerAttempt
  Stop an attempt after this many seconds even if data is still arriving (default 90).

.PARAMETER StallSeconds
  Abort an attempt and mark it STALLED if no data arrives for this many seconds (default 6).

.PARAMETER ConnectTimeoutSeconds
  Abort an attempt if no HTTP response headers arrive in this many seconds (default 20).

.PARAMETER PingCount
  Pings per target for gateway / 1.1.1.1 / 8.8.8.8 (default 10).

.PARAMETER Quick
  Short run: 1 attempt, 10 MB, 25 s max, 4 pings, no traceroute.

.PARAMETER SkipDownload
  Skip the download test and counters (static checks, DNS, TCP, MTU, ping, events only).

.PARAMETER SkipTraceRoute
  Skip the traceroute.

.PARAMETER IncludeTcpStats
  Also sample TCP segment/retransmission counters with netstat -s before and
  after the download test. Off by default because netstat -s takes about
  1-2 minutes to return on some Windows 11 systems.

.PARAMETER CopySource
  Optional source file to copy as a file-copy test, e.g. a file on a mapped
  network share or UNC path: -CopySource "Z:\software\CinebenchR23.zip".
  Uses the same PAUSE/STALL/TIME_LIMIT detection as the download test. The
  destination is a temp file unless -CopyDest is given and is deleted after
  the test unless -KeepCopy is used.

.PARAMETER CopyDest
  Destination file or folder for the copy test. Default:
  %TEMP%\network-diag-copy\<source file name>.

.PARAMETER CopySha256
  Optional expected SHA-256 (hex) of the source file; the copied file's hash
  is compared with it after a completed copy.

.PARAMETER CopyMaxSeconds
  Stop the copy test after this many seconds (default 300; 0 = no limit).

.PARAMETER CopyBufferKB
  Copy buffer size in KB (default 256).

.PARAMETER KeepCopy
  Keep the copied test file (default: the temp copy is deleted afterwards).

.PARAMETER OutputDirectory
  Folder for the report. Default: the folder containing the script; if that is
  not writable, the current folder, then TEMP, then the user profile.

.PARAMETER Admin
  Accepted for Network-Diag.bat, which requests elevation when this switch is
  present and then passes it through. The script itself does not elevate and
  performs the same read-only checks either way.
#>
[CmdletBinding()]
param(
    [string]$Url = '',
    [int]$SizeMB = 50,
    [int]$Attempts = 3,
    [int]$MaxSecondsPerAttempt = 90,
    [int]$StallSeconds = 6,
    [int]$ConnectTimeoutSeconds = 20,
    [int]$PingCount = 10,
    [int]$PingTimeoutMs = 1500,
    [string]$OutputDirectory = '',
    [string]$CopySource = '',
    [string]$CopyDest = '',
    [string]$CopySha256 = '',
    [int]$CopyMaxSeconds = 300,
    [int]$CopyBufferKB = 256,
    [switch]$KeepCopy,
    [switch]$Quick,
    [switch]$SkipDownload,
    [switch]$SkipTraceRoute,
    [switch]$IncludeTcpStats,
    [switch]$Admin
)

$ErrorActionPreference = 'Continue'
$ProgressPreference = 'SilentlyContinue'

if ($Quick) {
    if (-not $PSBoundParameters.ContainsKey('Attempts')) { $Attempts = 1 }
    if (-not $PSBoundParameters.ContainsKey('SizeMB')) { $SizeMB = 10 }
    if (-not $PSBoundParameters.ContainsKey('MaxSecondsPerAttempt')) { $MaxSecondsPerAttempt = 25 }
    if (-not $PSBoundParameters.ContainsKey('PingCount')) { $PingCount = 4 }
    if (-not $SkipTraceRoute) { $SkipTraceRoute = $true }
}
if ($Attempts -lt 1) { $Attempts = 1 }
if ($SizeMB -lt 1) { $SizeMB = 1 }
if ($StallSeconds -lt 2) { $StallSeconds = 2 }
if ($MaxSecondsPerAttempt -lt 5) { $MaxSecondsPerAttempt = 5 }
if ($ConnectTimeoutSeconds -lt 3) { $ConnectTimeoutSeconds = 3 }
if ($PingCount -lt 1) { $PingCount = 1 }
if ($CopyMaxSeconds -lt 0) { $CopyMaxSeconds = 0 }
if ($CopyBufferKB -lt 4) { $CopyBufferKB = 64 }
if ($CopyBufferKB -gt 8192) { $CopyBufferKB = 8192 }

# ---------------------------------------------------------------------------
# Report file (portable: next to the script, else current folder, else TEMP)
# ---------------------------------------------------------------------------
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$hostTag = 'unknown'
if ($env:COMPUTERNAME) { $hostTag = $env:COMPUTERNAME }
$hostTag = ($hostTag -replace '[^A-Za-z0-9._-]', '_')
$reportName = 'network-diag-report-' + $hostTag + '-' + $stamp + '.txt'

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
    param($Items, [int]$Width = 240)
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

function Get-Prop {
    param($Object, [string]$Name)
    if ($null -eq $Object) { return $null }
    $p = $Object.PSObject.Properties[$Name]
    if ($null -eq $p) { return $null }
    return $p.Value
}

function Invoke-Native {
    param([string]$FilePath, [string[]]$Arguments)
    try {
        $lines = & $FilePath @Arguments 2>&1 | ForEach-Object { [string]$_ }
        return ($lines -join [Environment]::NewLine).TrimEnd()
    } catch {
        return ('[failed to run ' + $FilePath + ': ' + (Get-InnerMessage $_) + ']')
    }
}

function Invoke-Section {
    param([string]$Title, [scriptblock]$Body)
    Write-Both ''
    Write-Both ('=' * 78)
    Write-Both ('== ' + $Title)
    Write-Both ('=' * 78)
    Show-Info ''
    Show-Info ('== ' + $Title) 'Cyan'
    $secSw = [System.Diagnostics.Stopwatch]::StartNew()
    try { & $Body } catch {
        $msg = Get-InnerMessage $_
        Write-Detail ('[section error] ' + $msg)
        Show-Info ('  [section error] ' + $msg) 'Yellow'
    }
    $secSw.Stop()
    Write-Detail ('[section took ' + [math]::Round($secSw.Elapsed.TotalSeconds, 1) + ' s]')
}

function Send-PingDf {
    param([string]$Target, [int]$PayloadSize, [int]$TimeoutMs = 2000)
    $ping = $null
    try {
        $ping = New-Object System.Net.NetworkInformation.Ping
        $opts = New-Object System.Net.NetworkInformation.PingOptions
        $opts.DontFragment = $true
        $opts.Ttl = 64
        $buf = [byte[]]::new($PayloadSize)
        $reply = $ping.Send($Target, $TimeoutMs, $buf, $opts)
        return [pscustomobject]@{ Status = [string]$reply.Status; Rtt = [int]$reply.RoundtripTime }
    } catch {
        return [pscustomobject]@{ Status = ('Error: ' + (Get-InnerMessage $_)); Rtt = 0 }
    } finally {
        if ($ping) { $ping.Dispose() }
    }
}

function Test-TcpIp {
    param([string]$Label, [string]$Address, [int]$Port, [int]$TimeoutMs = 5000, [string]$Family = 'IPv4')
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    $sock = $null
    try {
        $fam = [System.Net.Sockets.AddressFamily]::InterNetwork
        if ($Family -eq 'IPv6') { $fam = [System.Net.Sockets.AddressFamily]::InterNetworkV6 }
        $sock = New-Object System.Net.Sockets.Socket($fam, [System.Net.Sockets.SocketType]::Stream, [System.Net.Sockets.ProtocolType]::Tcp)
        $ipAddr = [System.Net.IPAddress]::Parse($Address)
        $ep = [System.Net.IPEndPoint]::new($ipAddr, $Port)
        $iar = $sock.BeginConnect($ep, $null, $null)
        if (-not $iar.AsyncWaitHandle.WaitOne($TimeoutMs)) {
            $sw.Stop()
            return [pscustomobject]@{ Label = $Label; Ok = $false; Ms = $sw.ElapsedMilliseconds; Error = ('timeout after ' + $TimeoutMs + ' ms') }
        }
        $sock.EndConnect($iar)
        $sw.Stop()
        return [pscustomobject]@{ Label = $Label; Ok = $true; Ms = $sw.ElapsedMilliseconds; Error = '' }
    } catch {
        $sw.Stop()
        return [pscustomobject]@{ Label = $Label; Ok = $false; Ms = $sw.ElapsedMilliseconds; Error = (Get-InnerMessage $_) }
    } finally {
        if ($sock) { try { $sock.Close() } catch { } }
    }
}

function Invoke-PingSeries {
    param([string]$Label, [string]$Target, [int]$Count = 10, [int]$TimeoutMs = 1500, [int]$GapMs = 250)
    $rtts = New-Object System.Collections.Generic.List[double]
    $lost = 0; $timeouts = 0; $errors = 0; $sent = 0
    for ($i = 0; $i -lt $Count; $i++) {
        $sent++
        $ping = $null
        try {
            $ping = New-Object System.Net.NetworkInformation.Ping
            $reply = $ping.Send($Target, $TimeoutMs)
            if ($reply.Status -eq [System.Net.NetworkInformation.IPStatus]::Success) {
                $rtts.Add([double]$reply.RoundtripTime)
            } else {
                $lost++
                if ($reply.Status -eq [System.Net.NetworkInformation.IPStatus]::TimedOut) { $timeouts++ }
            }
        } catch {
            $lost++; $errors++
        } finally {
            if ($ping) { $ping.Dispose() }
        }
        if ($i -lt ($Count - 1)) { Start-Sleep -Milliseconds $GapMs }
    }
    $received = $rtts.Count
    $lossPct = 0.0
    if ($sent -gt 0) { $lossPct = [math]::Round(100.0 * $lost / $sent, 1) }
    $minMs = 0.0; $maxMs = 0.0; $avgMs = 0.0; $jitter = 0.0
    if ($received -gt 0) {
        $minMs = [math]::Round((($rtts | Measure-Object -Minimum).Minimum), 1)
        $maxMs = [math]::Round((($rtts | Measure-Object -Maximum).Maximum), 1)
        $avgMs = [math]::Round((($rtts | Measure-Object -Average).Average), 1)
        if ($received -gt 1) {
            $diffs = 0.0
            for ($j = 1; $j -lt $received; $j++) { $diffs += [math]::Abs($rtts[$j] - $rtts[$j - 1]) }
            $jitter = [math]::Round($diffs / ($received - 1), 1)
        }
    }
    return [pscustomobject]@{
        Label = $Label; Target = $Target; Sent = $sent; Received = $received; Lost = $lost; LossPct = $lossPct
        MinMs = $minMs; AvgMs = $avgMs; MaxMs = $maxMs; JitterMs = $jitter; Timeouts = $timeouts; Errors = $errors
    }
}

function Get-AdapterStatMap {
    $map = @{}
    foreach ($a in @($script:R.Adapters)) {
        if ($a.Status -ne 'Up') { continue }
        try {
            $st = Get-NetAdapterStatistics -Name $a.Name -ErrorAction Stop
            $map[$a.Name] = $st
        } catch { }
    }
    return $map
}

function Get-TcpCounters {
    $sent = [int64]0; $retrans = [int64]0; $found = $false
    foreach ($proto in @('tcp', 'tcpv6')) {
        try {
            $out = & netstat.exe -s -p $proto 2>$null
            foreach ($line in @($out)) {
                $s = [string]$line
                if ($s -match '^\s*Segments Sent\s*=\s*(\d+)') { $sent += [int64]$Matches[1]; $found = $true }
                if ($s -match '^\s*Segments Retransmitted\s*=\s*(\d+)') { $retrans += [int64]$Matches[1]; $found = $true }
            }
        } catch { }
    }
    if ($found) { return [pscustomobject]@{ Sent = $sent; Retrans = $retrans } }
    return $null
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

function Invoke-FileCopyTest {
    param(
        [string]$SourcePath,
        [string]$DestPath,
        [int]$StallSeconds,
        [int]$MaxSeconds,
        [int]$BufferKB,
        [double]$PauseSeconds = 1.0
    )
    $bufferSize = $BufferKB * 1024
    Write-Both ''
    Write-Both ('--- File copy test: ' + $SourcePath + ' -> ' + $DestPath + ' ---')
    Show-Info ('  Copy: ' + $SourcePath + ' -> ' + $DestPath)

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
                break
            }
            $sec = [int][math]::Floor($now)
            if ($buckets.ContainsKey($sec)) { $buckets[$sec] = [int64]$buckets[$sec] + [int64]$n } else { $buckets[$sec] = [int64]$n }
            if (($now - $lastProgressPrint) -ge 1.0) {
                $lastProgressPrint = $now
                $avgNow = 0.0
                if ($now -gt 0) { $avgNow = ($totalBytes / 1MB) / $now }
                Show-Info ('    t=' + ([math]::Round($now, 1).ToString()).PadLeft(5) + ' s  ' + (Format-Bytes $totalBytes).PadLeft(10) + '  avg ' + ('{0:N2}' -f $avgNow) + ' MB/s')
            }
            if ($maxMs -gt 0 -and $sw.Elapsed.TotalMilliseconds -ge $maxMs) {
                $outcome = 'TIME_LIMIT'
                $errorText = ('time limit ' + $MaxSeconds + ' s reached while still copying')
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
        try { $destHash = Get-Sha256Hex -Path $DestPath } catch { $destHash = ''; Write-Detail ('[copy hash error] ' + (Get-InnerMessage $_)) }
    }
    if ($outcome -ne 'OK' -and -not $KeepCopy) {
        try { if (Test-Path -LiteralPath $DestPath) { Remove-Item -LiteralPath $DestPath -Force -ErrorAction SilentlyContinue } } catch { }
    }
    $res = [pscustomobject]@{
        Source = $SourcePath; Destination = $DestPath; Outcome = $outcome; Bytes = $totalBytes; SourceLength = $sourceLength
        DurationSec = [math]::Round($durationSec, 2); FirstByteSec = [math]::Round($firstByteSec, 2); AvgMBps = $avg
        Pauses = @($pauses.ToArray()); MaxGapSec = [math]::Round($maxGap, 2); Error = $errorText
        DestSha256 = $destHash; StartTime = $copyStart; EndTime = $copyEnd; Timeline = $timeline
        HashExpected = ''; HashMatch = $null; WlanDuring = @()
    }
    return $res
}

function Invoke-DownloadAttempt {
    param(
        [int]$Number,
        [string]$Url,
        [int]$MaxSeconds,
        [int]$StallSeconds,
        [int]$ConnectTimeoutSeconds,
        [double]$PauseSeconds = 1.0
    )
    Write-Both ''
    Write-Both ('--- Attempt ' + $Number + ': GET ' + $Url + ' ---')
    Show-Info ('  Attempt ' + $Number + ': GET ' + $Url)

    $outcome = 'ERROR'
    $errorText = ''
    $statusCode = 0
    $contentLength = [int64](-1)
    $totalBytes = [int64]0
    $pauses = New-Object System.Collections.Generic.List[object]
    $buckets = @{}
    $maxGap = 0.0
    $headersSec = 0.0
    $firstByteSec = 0.0
    $durationSec = 0.0
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    $client = $null
    $response = $null
    $stream = $null
    $cts = $null
    try {
        try { Add-Type -AssemblyName System.Net.Http -ErrorAction SilentlyContinue } catch { }
        try {
            [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor [System.Net.SecurityProtocolType]::Tls12
        } catch { }
        $handler = [System.Net.Http.HttpClientHandler]::new()
        $handler.AllowAutoRedirect = $true
        $client = [System.Net.Http.HttpClient]::new($handler)
        $client.Timeout = [System.Threading.Timeout]::InfiniteTimeSpan
        try { [void]$client.DefaultRequestHeaders.UserAgent.ParseAdd('network-diag/1.0') } catch { }
        $cts = [System.Threading.CancellationTokenSource]::new()
        $request = [System.Net.Http.HttpRequestMessage]::new([System.Net.Http.HttpMethod]::Get, $Url)
        $sendTask = $client.SendAsync($request, [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead, $cts.Token)
        $connectMs = $ConnectTimeoutSeconds * 1000
        $gotHeaders = $false
        try { $gotHeaders = $sendTask.Wait($connectMs) } catch { $gotHeaders = $true }
        if (-not $gotHeaders) {
            $outcome = 'CONNECT_TIMEOUT'
            $errorText = ('no HTTP response headers within ' + $ConnectTimeoutSeconds + ' s')
            try { $cts.Cancel() } catch { }
            Write-Both ('  !! CONNECT TIMEOUT: ' + $errorText) 'Red'
        } else {
            try {
                $response = $sendTask.Result
                $headersSec = $sw.Elapsed.TotalSeconds
                $statusCode = [int]$response.StatusCode
                if ($response.Content -and $null -ne $response.Content.Headers.ContentLength) {
                    $contentLength = [int64]$response.Content.Headers.ContentLength
                }
                Write-Detail ('Response: HTTP ' + $statusCode + ' ' + $response.ReasonPhrase + '; headers after ' + [math]::Round($headersSec, 2) + ' s; Content-Length=' + $contentLength)
                if ($statusCode -lt 200 -or $statusCode -ge 300) {
                    $outcome = 'HTTP_ERROR'
                    $errorText = ('HTTP status ' + $statusCode + ' ' + $response.ReasonPhrase)
                } else {
                    $stream = $response.Content.ReadAsStreamAsync().Result
                    $buffer = [byte[]]::new(65536)
                    $lastData = 0.0
                    $lastProgressPrint = -10.0
                    $gotFirst = $false
                    $stopReading = $false
                    $maxMs = $MaxSeconds * 1000
                    $stallMs = $StallSeconds * 1000
                    while (-not $stopReading) {
                        $finished = $false
                        $readError = $null
                        $task = $null
                        try {
                            $task = $stream.ReadAsync($buffer, 0, $buffer.Length, $cts.Token)
                            $finished = $task.Wait($stallMs)
                        } catch {
                            $readError = $_
                        }
                        if ($readError) {
                            $now = $sw.Elapsed.TotalSeconds
                            $gapNow = $now - $lastData
                            if ($gotFirst -and $gapNow -gt $maxGap) { $maxGap = $gapNow }
                            if ($headersSec -le 0) { $outcome = 'CONNECT_FAILED' } else { $outcome = 'ERROR' }
                            $errorText = ('read error: ' + (Get-InnerMessage $readError))
                            break
                        }
                        if (-not $finished) {
                            $now = $sw.Elapsed.TotalSeconds
                            $gapNow = $now - $lastData
                            if ($gapNow -gt $maxGap) { $maxGap = $gapNow }
                            $outcome = 'STALLED'
                            $errorText = ('no data for ' + [math]::Round($gapNow, 1) + ' s (aborted; got ' + (Format-Bytes $totalBytes) + ')')
                            Write-Both ('  !! STALL: no data for ' + [math]::Round($gapNow, 1) + ' s at t=' + [math]::Round($now, 1) + ' s; aborting attempt') 'Red'
                            try { $cts.Cancel() } catch { }
                            break
                        }
                        $n = 0
                        try {
                            $n = $task.Result
                        } catch {
                            $outcome = 'ERROR'
                            $errorText = ('read error: ' + (Get-InnerMessage $_))
                            break
                        }
                        $now = $sw.Elapsed.TotalSeconds
                        if ($n -le 0) {
                            if ($contentLength -ge 0 -and $totalBytes -lt $contentLength) {
                                $outcome = 'TRUNCATED'
                                $errorText = ('connection closed after ' + (Format-Bytes $totalBytes) + ' of ' + (Format-Bytes $contentLength))
                            } else {
                                $outcome = 'OK'
                            }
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
                        $sec = [int][math]::Floor($now)
                        if ($buckets.ContainsKey($sec)) { $buckets[$sec] = [int64]$buckets[$sec] + [int64]$n } else { $buckets[$sec] = [int64]$n }
                        if (($now - $lastProgressPrint) -ge 1.0) {
                            $lastProgressPrint = $now
                            $avgNow = 0.0
                            if ($now -gt 0) { $avgNow = ($totalBytes / 1MB) / $now }
                            Show-Info ('    t=' + ([math]::Round($now, 1).ToString()).PadLeft(5) + ' s  ' + (Format-Bytes $totalBytes).PadLeft(10) + '  avg ' + ('{0:N2}' -f $avgNow) + ' MB/s')
                        }
                        if ($sw.Elapsed.TotalMilliseconds -ge $maxMs) {
                            $outcome = 'TIME_LIMIT'
                            $errorText = ('time limit ' + $MaxSeconds + ' s reached while still receiving')
                            try { $cts.Cancel() } catch { }
                            break
                        }
                    }
                }
            } catch {
                if ($headersSec -le 0) { $outcome = 'CONNECT_FAILED' } else { $outcome = 'ERROR' }
                $errorText = (Get-InnerMessage $_)
            }
        }
    } catch {
        $outcome = 'CONNECT_FAILED'
        $errorText = (Get-InnerMessage $_)
    } finally {
        $sw.Stop()
        $durationSec = $sw.Elapsed.TotalSeconds
        try { if ($cts) { $cts.Cancel() } } catch { }
        try { if ($stream) { $stream.Dispose() } } catch { }
        try { if ($response) { $response.Dispose() } } catch { }
        try { if ($client) { $client.Dispose() } } catch { }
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
    $res = [pscustomobject]@{
        Attempt = $Number; Outcome = $outcome; Bytes = $totalBytes; ContentLength = $contentLength
        DurationSec = [math]::Round($durationSec, 2); HeadersSec = [math]::Round($headersSec, 2); FirstByteSec = [math]::Round($firstByteSec, 2)
        AvgMBps = $avg; Pauses = @($pauses.ToArray()); MaxGapSec = [math]::Round($maxGap, 2); StatusCode = $statusCode
        Error = $errorText; Timeline = $timeline
    }
    return $res
}

function Get-WinEventSafe {
    param([hashtable]$Filter, [int]$MaxEvents = 4000)
    $script:LastEventQueryError = ''
    try {
        return @(Get-WinEvent -FilterHashtable $Filter -MaxEvents $MaxEvents -ErrorAction Stop)
    } catch {
        $msg = Get-InnerMessage $_
        if ($msg -notmatch 'No events were found|NoMatchingEventsFound') { $script:LastEventQueryError = $msg }
        return @()
    }
}

function Write-EventGroup {
    param([string]$Title, [string]$MatchPattern, [int]$Hours = 48, [int[]]$Ids = @(), [int]$MaxList = 12)
    Write-Detail ''
    Write-Detail ('-- ' + $Title + ' (last ' + $Hours + ' h, warning/error/critical) --')
    $script:LastEventQueryError = ''
    $all = @()
    $all = @(Get-WinEventSafe -Filter @{ LogName = 'System'; StartTime = (Get-Date).AddHours(-1 * $Hours); Level = 1, 2, 3 })
    if ($script:LastEventQueryError) { Write-Detail ('[event query error] ' + $script:LastEventQueryError) }
    $events = @($all | Where-Object {
            $pn = [string]$_.ProviderName
            $match = $false
            if ($MatchPattern -and $pn -match $MatchPattern) { $match = $true }
            if (-not $match -and @($Ids).Count -gt 0 -and (@($Ids) -contains [int]$_.Id)) { $match = $true }
            $match
        })
    if ($events.Count -eq 0) {
        Write-Detail '(no matching events)'
        return
    }
    $groups = @($events | Group-Object { ([string]$_.ProviderName) + ' | Id ' + $_.Id + ' | ' + $_.LevelDisplayName } |
        Sort-Object Count -Descending | Select-Object -First 20 | ForEach-Object {
            $last = ($_.Group | Sort-Object TimeCreated -Descending | Select-Object -First 1).TimeCreated
            [pscustomobject]@{ Count = $_.Count; ProviderAndId = $_.Name; LastSeen = $last.ToString('yyyy-MM-dd HH:mm:ss') }
        })
    Write-Detail ('Total matching events: ' + $events.Count)
    Write-Table $groups 200
    Write-Detail ('Most recent ' + [math]::Min($MaxList, $events.Count) + ':')
    $recent = @($events | Sort-Object TimeCreated -Descending | Select-Object -First $MaxList)
    foreach ($e in $recent) {
        $msg = ''
        try { $msg = [string]$e.Message } catch { }
        $msg = ($msg -replace '\s+', ' ').Trim()
        if ($msg.Length -gt 240) { $msg = $msg.Substring(0, 240) + '...' }
        Write-Detail ('  ' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '  ' + $e.LevelDisplayName + '  ' + $e.ProviderName + ' [' + $e.Id + ']  ' + $msg)
    }
    return $events
}

# ---------------------------------------------------------------------------
# Shared state
# ---------------------------------------------------------------------------
$script:R = @{}
$script:R.Downloads = @()
$script:R.Pings = @()
$script:R.DnsLookups = @()
$script:R.TcpTests = @()
$script:R.WlanEvents = @()
$script:R.WlanOperationalEvents = @()
$script:R.CopyResult = $null
$script:R.CopyStatDeltas = @()
$script:R.NetEvents = @()
$script:R.StorageEvents = @()
$script:R.ProblemDevices = @()
$script:R.FilterBindings = @()
$script:R.PowerOffAdapter = ''
$script:R.ProxyEnabled = $false
$script:R.ProxyServer = ''
$script:R.ProxyPac = ''
$script:R.MtuKnown = $false
$script:R.WifiSignal = $null
$script:R.WifiAdapters = @()
$script:R.IsWifi = $false
$script:R.PrimaryIsWifi = $false
$script:R.Gateway = ''
$script:Findings = New-Object System.Collections.Generic.List[object]

function Add-Finding {
    param([string]$Level, [string]$Text)
    $script:Findings.Add([pscustomobject]@{ Level = $Level; Text = $Text })
}

$runStart = Get-Date
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

$dlUrl = $Url
$sizeCapped = $false
if ([string]::IsNullOrWhiteSpace($dlUrl)) {
    $reqMB = $SizeMB
    if ($reqMB -gt 50) { $reqMB = 50; $sizeCapped = $true }
    $dlUrl = 'https://speed.cloudflare.com/__down?bytes=' + ([int64]$reqMB * 1MB)
}
$script:DlUrl = $dlUrl
$dlHost = ''
$dlPort = 443
try {
    $dlUri = [System.Uri]::new($dlUrl)
    $dlHost = $dlUri.Host
    $dlPort = $dlUri.Port
} catch { }

Write-Both 'Network diagnostic report'
Write-Both ('=' * 78)
Write-Both ('Generated   : ' + $runStart.ToString('yyyy-MM-dd HH:mm:ss zzz'))
Write-Both ('Computer    : ' + $env:COMPUTERNAME)
Write-Both ('User        : ' + $env:USERNAME + '   Administrator: ' + $isAdmin)
Write-Both ('PowerShell  : ' + $PSVersionTable.PSVersion.ToString())
Write-Both ('Download URL: ' + $dlUrl)
Write-Both ('Settings    : Attempts=' + $Attempts + ' SizeMB=' + $SizeMB + ' MaxSeconds=' + $MaxSecondsPerAttempt + ' StallSeconds=' + $StallSeconds + ' ConnectTimeout=' + $ConnectTimeoutSeconds + ' PingCount=' + $PingCount + ' Quick=' + $Quick + ' SkipDownload=' + $SkipDownload + ' SkipTraceRoute=' + $SkipTraceRoute + ' IncludeTcpStats=' + $IncludeTcpStats)
Write-Both ('Report file : ' + $script:ReportPath)
if ($sizeCapped) { Write-Both 'Note        : request size capped at 50 MB for the default public test URL (Cloudflare rejects larger requests); pass -Url for larger files.' }
if (-not [string]::IsNullOrWhiteSpace($CopySource)) {
    Write-Both ('Copy test   : ' + $CopySource + ' -> [' + $CopyDest + '] KeepCopy=' + $KeepCopy + ' CopyMaxSeconds=' + $CopyMaxSeconds + ' CopyBufferKB=' + $CopyBufferKB)
    if ($CopySha256) { Write-Both ('Copy SHA256 : ' + $CopySha256) }
}
Write-Both ''
Write-Both 'This run is READ-ONLY: it makes no configuration changes. It only writes this report.'

Show-Info ('Network diagnostic starting on ' + $env:COMPUTERNAME + ' (admin=' + $isAdmin + ')') 'Cyan'
Show-Info ('Test URL: ' + $dlUrl)

# ---------------------------------------------------------------------------
# 1. System info
# ---------------------------------------------------------------------------
try {
    $os = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
    $cs = Get-CimInstance Win32_ComputerSystem -ErrorAction Stop
    $boot = $os.LastBootUpTime
    $up = (Get-Date) - $boot
    Write-Both ('OS          : ' + $os.Caption + ' ' + $os.Version + ' (build ' + $os.BuildNumber + ')')
    Write-Both ('Hardware    : ' + $cs.Manufacturer.Trim() + ' ' + $cs.Model.Trim())
    Write-Both ('Last boot   : ' + $boot.ToString('yyyy-MM-dd HH:mm:ss') + '  (up ' + [int]$up.TotalHours + 'h ' + $up.Minutes + 'm)')
    $script:R.BootTime = $boot
} catch {
    Write-Both ('[system info error] ' + (Get-InnerMessage $_))
}

# ---------------------------------------------------------------------------
# 2. Adapters and IP configuration
# ---------------------------------------------------------------------------
Invoke-Section 'Network adapters and IP configuration' {
    $adapters = @(Get-NetAdapter -ErrorAction Stop | Sort-Object @{ Expression = { if ($_.Status -eq 'Up') { 0 } else { 1 } } }, InterfaceIndex)
    $script:R.Adapters = $adapters
    $rows = @()
    foreach ($ad in $adapters) {
        $dd = ''
        try { if ($ad.DriverDate) { $dd = $ad.DriverDate.ToString('yyyy-MM-dd') } } catch { }
        $rows += [pscustomobject]@{
            Name = $ad.Name; Description = $ad.InterfaceDescription; Status = $ad.Status
            LinkSpeed = $ad.LinkSpeed; Media = $ad.MediaType; ifIndex = $ad.ifIndex
            DriverProvider = $ad.DriverProvider; DriverVersion = $ad.DriverVersion; DriverDate = $dd
        }
    }
    Write-Detail 'Adapters:'
    Write-Table $rows 260

    $upAdapters = @($adapters | Where-Object { $_.Status -eq 'Up' })
    if ($upAdapters.Count -eq 0) { Write-Detail 'No network adapter is Up.' }

    foreach ($a in $upAdapters) {
        Write-Detail ''
        Write-Detail ('-- Adapter: ' + $a.Name + ' [' + $a.InterfaceDescription + '] (' + $a.Status + ', ' + $a.LinkSpeed + ') --')
        try {
            $ips = @(Get-NetIPAddress -InterfaceIndex $a.ifIndex -ErrorAction Stop | Where-Object { $_.AddressFamily -in @('IPv4', 'IPv6') } | Select-Object AddressFamily, IPAddress, PrefixLength, AddressState)
            Write-Detail 'IP addresses:'
            Write-Table $ips 200
        } catch { Write-Detail ('[IP address query error] ' + (Get-InnerMessage $_)) }
        try {
            $iface = @(Get-NetIPInterface -InterfaceIndex $a.ifIndex -ErrorAction Stop | Select-Object AddressFamily, ConnectionState, Dhcp, InterfaceMetric, NlMtu)
            Write-Detail 'Interface settings (metric / MTU / DHCP / state):'
            Write-Table $iface 200
        } catch { Write-Detail ('[interface query error] ' + (Get-InnerMessage $_)) }
        try {
            $dns = @(Get-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ErrorAction Stop | ForEach-Object {
                    [pscustomobject]@{ Family = $_.AddressFamily; Servers = (@($_.ServerAddresses) -join ', ') }
                })
            Write-Detail 'DNS servers:'
            Write-Table $dns 200
        } catch { Write-Detail ('[DNS server query error] ' + (Get-InnerMessage $_)) }
        try {
            $bind = @(Get-NetAdapterBinding -Name $a.Name -ErrorAction Stop | Where-Object { $_.Enabled } | Select-Object DisplayName, ComponentID)
            Write-Detail 'Enabled bindings / filter drivers:'
            Write-Table $bind 220
            $nonMs = @($bind | Where-Object { [string]$_.ComponentID -notmatch '^ms_' })
            foreach ($nb in $nonMs) { $script:R.FilterBindings += ($a.Name + ': ' + $nb.DisplayName + ' (' + $nb.ComponentID + ')') }
        } catch { Write-Detail ('[binding query error] ' + (Get-InnerMessage $_)) }
        try {
            $pm = Get-NetAdapterPowerManagement -Name $a.Name -ErrorAction Stop
            Write-Detail 'Power management:'
            Write-Detail (($pm | Format-List | Out-String -Width 220).TrimEnd())
            try {
                if ([string]$pm.AllowComputerToTurnOffDevice -match 'True') { $script:R.PowerOffAdapter = $a.Name }
            } catch { }
        } catch {
            Write-Detail ('Power management: unable to read (' + (Get-InnerMessage $_) + ')')
        }
        try {
            $adv = @(Get-NetAdapterAdvancedProperty -Name $a.Name -ErrorAction Stop | Select-Object DisplayName, DisplayValue, RegistryKeyword)
            Write-Detail 'Advanced properties:'
            Write-Table $adv 220
        } catch { Write-Detail ('Advanced properties: unable to read (' + (Get-InnerMessage $_) + ')') }
    }

    $wifiAdapters = @($upAdapters | Where-Object {
            ([string]$_.NdisPhysicalMedium -eq '9') -or ([string]$_.PhysicalMediaType -match '802\.11|Wireless|Native') -or
            ([string]$_.InterfaceDescription -match 'Wi-?Fi|Wireless|WLAN|802\.11') -or ([string]$_.Name -match 'Wi-?Fi|WLAN')
        })
    $script:R.WifiAdapters = $wifiAdapters
    if ($wifiAdapters.Count -gt 0) {
        $script:R.IsWifi = $true
        Write-Detail ''
        Write-Detail '-- Wi-Fi status (netsh wlan show interfaces) --'
        $wlanOut = Invoke-Native 'netsh.exe' @('wlan', 'show', 'interfaces')
        Write-Detail $wlanOut
        foreach ($line in ($wlanOut -split "`r?`n")) {
            if ($line -match '^\s*Signal\s*:\s*(\d+)%') { $script:R.WifiSignal = [int]$Matches[1] }
        }
        if ($null -eq $script:R.WifiSignal) {
            # Locale-independent fallback: the only bare percentage line in this output is the signal quality.
            foreach ($line in ($wlanOut -split "`r?`n")) {
                if ($line -match '^\s*[^:]+:\s*(\d{1,3})\s*%\s*$') {
                    $sigVal = [int]$Matches[1]
                    if ($sigVal -ge 0 -and $sigVal -le 100) { $script:R.WifiSignal = $sigVal; break }
                }
            }
        }
        $sigText = 'unknown'
        if ($null -ne $script:R.WifiSignal) { $sigText = [string]$script:R.WifiSignal + '%' }
        Show-Info ('  Wi-Fi adapter active: signal ' + $sigText + ' (' + $wifiAdapters[0].InterfaceDescription + ')')
    } else {
        Write-Detail 'No active Wi-Fi adapter detected.'
    }

    Write-Detail ''
    Write-Detail '-- Problem devices (present, status not OK) --'
    try {
        $pd = @(Get-PnpDevice -PresentOnly -ErrorAction Stop | Where-Object { $_.Status -ne 'OK' -or ($null -ne $_.Problem -and $_.Problem -ne 0) } | Select-Object Class, FriendlyName, Status, Problem, InstanceId)
        $script:R.ProblemDevices = $pd
        Write-Table $pd 240
        if ($pd.Count -gt 0) { Show-Info ('  Problem devices present: ' + $pd.Count + ' (see report)') 'Yellow' }
    } catch { Write-Detail ('[problem device query error] ' + (Get-InnerMessage $_)) }
}

# ---------------------------------------------------------------------------
# 3. Routes, proxy, TCP settings
# ---------------------------------------------------------------------------
Invoke-Section 'Routes, proxy and TCP settings' {
    $routes = @(Get-NetRoute -AddressFamily IPv4 -DestinationPrefix '0.0.0.0/0' -ErrorAction SilentlyContinue)
    $rrows = @()
    foreach ($r in $routes) {
        $im = 0
        try { $ipi = Get-NetIPInterface -InterfaceIndex $r.InterfaceIndex -AddressFamily IPv4 -ErrorAction Stop; $im = [int]$ipi.InterfaceMetric } catch { }
        $rrows += [pscustomobject]@{
            ifIndex = $r.InterfaceIndex; Adapter = $r.InterfaceAlias; NextHop = $r.NextHop
            RouteMetric = $r.RouteMetric; InterfaceMetric = $im; Effective = ([int]$r.RouteMetric + $im)
        }
    }
    Write-Detail 'IPv4 default routes:'
    Write-Table $rrows 200
    try {
        $v6routes = @(Get-NetRoute -AddressFamily IPv6 -DestinationPrefix '::/0' -ErrorAction SilentlyContinue | Select-Object ifIndex, InterfaceAlias, NextHop, RouteMetric)
        Write-Detail 'IPv6 default routes:'
        Write-Table $v6routes 200
    } catch { }

    $best = @($rrows | Sort-Object Effective | Select-Object -First 1)
    if ($best.Count -gt 0) {
        $script:R.Gateway = [string]$best[0].NextHop
        $script:R.PrimaryInterfaceIndex = [int]$best[0].ifIndex
        $script:R.PrimaryInterfaceAlias = [string]$best[0].Adapter
        Show-Info ('  Default route via ' + $script:R.Gateway + ' on ' + $script:R.PrimaryInterfaceAlias)
    } else {
        Write-Detail 'No IPv4 default route found.'
        Show-Info '  No IPv4 default route found.' 'Yellow'
    }

    $up = @($script:R.Adapters | Where-Object { $_.Status -eq 'Up' })
    if ($script:R.PrimaryInterfaceIndex) {
        $cand = @($up | Where-Object { $_.ifIndex -eq $script:R.PrimaryInterfaceIndex } | Select-Object -First 1)
        if ($cand.Count -gt 0) { $script:R.PrimaryAdapter = $cand[0] }
    }
    if (-not $script:R.PrimaryAdapter -and $up.Count -gt 0) { $script:R.PrimaryAdapter = $up[0] }
    if ($script:R.PrimaryAdapter) {
        $wmatch = @($script:R.WifiAdapters | Where-Object { $_.ifIndex -eq $script:R.PrimaryAdapter.ifIndex })
        if ($wmatch.Count -gt 0) { $script:R.PrimaryIsWifi = $true }
    }

    Write-Detail ''
    Write-Detail '-- netsh int tcp show global --'
    Write-Detail (Invoke-Native 'netsh.exe' @('int', 'tcp', 'show', 'global'))
    Write-Detail ''
    Write-Detail '-- netsh winhttp show proxy --'
    Write-Detail (Invoke-Native 'netsh.exe' @('winhttp', 'show', 'proxy'))
    Write-Detail ''
    Write-Detail '-- Internet Settings proxy (HKCU) --'
    try {
        $inet = Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings' -ErrorAction Stop
        $pe = 0
        if ($null -ne $inet.ProxyEnable) { $pe = [int]$inet.ProxyEnable }
        $ps = ''
        if ($inet.ProxyServer) { $ps = [string]$inet.ProxyServer }
        $pac = ''
        if ($inet.AutoConfigURL) { $pac = [string]$inet.AutoConfigURL }
        Write-Detail ('ProxyEnable = ' + $pe + '; ProxyServer = [' + $ps + ']; AutoConfigURL = [' + $pac + ']')
        $script:R.ProxyEnabled = ($pe -ne 0 -or $ps -ne '' -or $pac -ne '')
        $script:R.ProxyServer = $ps
        $script:R.ProxyPac = $pac
    } catch { Write-Detail ('[proxy registry read error] ' + (Get-InnerMessage $_)) }
    foreach ($n in @('HTTP_PROXY', 'HTTPS_PROXY', 'ALL_PROXY', 'NO_PROXY')) {
        $v = [Environment]::GetEnvironmentVariable($n)
        if ($v) { Write-Detail ('Environment ' + $n + ' = ' + $v) }
    }
    if ($script:R.ProxyEnabled) { Show-Info '  Proxy settings found (see report)' }

    Write-Detail ''
    Write-Detail '-- Offload settings --'
    foreach ($a in $up) {
        foreach ($kind in @('ChecksumOffload', 'Lso', 'Rsc')) {
            try {
                $o = $null
                if ($kind -eq 'ChecksumOffload') { $o = Get-NetAdapterChecksumOffload -Name $a.Name -ErrorAction Stop }
                elseif ($kind -eq 'Lso') { $o = Get-NetAdapterLso -Name $a.Name -ErrorAction Stop }
                else { $o = Get-NetAdapterRsc -Name $a.Name -ErrorAction Stop }
                Write-Detail ($a.Name + ' ' + $kind + ':')
                Write-Detail (($o | Format-Table -AutoSize | Out-String -Width 220).TrimEnd())
            } catch { Write-Detail ($a.Name + ' ' + $kind + ': unable to read (' + (Get-InnerMessage $_) + ')') }
        }
    }
}

# ---------------------------------------------------------------------------
# 4. DNS
# ---------------------------------------------------------------------------
Invoke-Section 'DNS resolution test' {
    $names = New-Object System.Collections.Generic.List[string]
    if ($dlHost -and -not ($dlHost -match '^\d+\.\d+\.\d+\.\d+$')) { $names.Add($dlHost) }
    foreach ($n in @('speed.cloudflare.com', 'www.microsoft.com')) {
        if ($names -notcontains $n) { $names.Add($n) }
    }
    $lookups = @()
    foreach ($n in $names) {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try {
            $res = @(Resolve-DnsName -Name $n -Type A -DnsOnly -ErrorAction Stop)
            $sw.Stop()
            $addrs = @($res | Where-Object { $_.IPAddress } | ForEach-Object { [string]$_.IPAddress })
            $lookups += [pscustomobject]@{ Name = $n; Type = 'A'; Ok = $true; Ms = $sw.ElapsedMilliseconds; Addresses = (@($addrs) -join ', '); Error = '' }
        } catch {
            $sw.Stop()
            $lookups += [pscustomobject]@{ Name = $n; Type = 'A'; Ok = $false; Ms = $sw.ElapsedMilliseconds; Addresses = ''; Error = (Get-InnerMessage $_) }
        }
    }
    if ($dlHost -and -not ($dlHost -match '^\d+\.\d+\.\d+\.\d+$')) {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try {
            $res6 = @(Resolve-DnsName -Name $dlHost -Type AAAA -DnsOnly -ErrorAction Stop)
            $sw.Stop()
            $a6 = @($res6 | Where-Object { $_.IPAddress } | ForEach-Object { [string]$_.IPAddress })
            $lookups += [pscustomobject]@{ Name = $dlHost; Type = 'AAAA'; Ok = $true; Ms = $sw.ElapsedMilliseconds; Addresses = (@($a6) -join ', '); Error = '' }
        } catch {
            $sw.Stop()
            $lookups += [pscustomobject]@{ Name = $dlHost; Type = 'AAAA'; Ok = $false; Ms = $sw.ElapsedMilliseconds; Addresses = ''; Error = (Get-InnerMessage $_) }
        }
    }
    $script:R.DnsLookups = $lookups
    Write-Detail 'DNS lookups:'
    Write-Table $lookups 240
    foreach ($l in $lookups) {
        if ($l.Ok) { Show-Info ('  DNS ' + $l.Name + ' (' + $l.Type + ') -> ' + $l.Addresses + ' (' + $l.Ms + ' ms)') }
        else { Show-Info ('  DNS ' + $l.Name + ' (' + $l.Type + ') FAILED: ' + $l.Error) 'Yellow' }
    }
}

# ---------------------------------------------------------------------------
# 5. TCP connect tests
# ---------------------------------------------------------------------------
Invoke-Section 'TCP connect tests' {
    $tests = @()
    if ($dlHost) {
        try {
            $dnsIps = @([System.Net.Dns]::GetHostAddresses($dlHost))
            $v4 = @($dnsIps | Where-Object { $_.AddressFamily -eq [System.Net.Sockets.AddressFamily]::InterNetwork } | Select-Object -First 1)
            $v6 = @($dnsIps | Where-Object { $_.AddressFamily -eq [System.Net.Sockets.AddressFamily]::InterNetworkV6 } | Select-Object -First 1)
            if ($v6.Count -eq 0) {
                try {
                    $v6recs = @(Resolve-DnsName -Name $dlHost -Type AAAA -DnsOnly -ErrorAction SilentlyContinue | Where-Object { $_.IPAddress })
                    if ($v6recs.Count -gt 0) { $v6 = @([System.Net.IPAddress]::Parse([string]$v6recs[0].IPAddress)) }
                } catch { }
            }
            if ($v4.Count -gt 0) {
                $ip4 = $v4[0].IPAddressToString
                $tests += (Test-TcpIp -Label ($dlHost + ' IPv4 ' + $ip4 + ':' + $dlPort) -Address $ip4 -Port $dlPort -TimeoutMs 5000 -Family 'IPv4')
            }
            if ($v6.Count -gt 0) {
                $ip6 = $v6[0].IPAddressToString
                $tests += (Test-TcpIp -Label ($dlHost + ' IPv6 [' + $ip6 + ']:' + $dlPort) -Address $ip6 -Port $dlPort -TimeoutMs 5000 -Family 'IPv6')
            }
            if ($v4.Count -eq 0 -and $v6.Count -eq 0) { Write-Detail ('Could not resolve ' + $dlHost + ' for TCP test.') }
        } catch { Write-Detail ('[resolve for TCP test failed] ' + (Get-InnerMessage $_)) }
    }
    $tests += (Test-TcpIp -Label '1.1.1.1:443' -Address '1.1.1.1' -Port 443 -TimeoutMs 5000 -Family 'IPv4')
    $tests += (Test-TcpIp -Label '8.8.8.8:443' -Address '8.8.8.8' -Port 443 -TimeoutMs 5000 -Family 'IPv4')
    $script:R.TcpTests = $tests
    Write-Detail 'TCP connect results:'
    Write-Table $tests 240
    foreach ($t in $tests) {
        if ($t.Ok) { Show-Info ('  TCP ' + $t.Label + ' OK (' + $t.Ms + ' ms)') }
        else { Show-Info ('  TCP ' + $t.Label + ' FAILED: ' + $t.Error) 'Yellow' }
    }
}

# ---------------------------------------------------------------------------
# 6. Path MTU
# ---------------------------------------------------------------------------
Invoke-Section 'Path MTU test (ping with do-not-fragment)' {
    $mtuTarget = '1.1.1.1'
    if ($dlHost) {
        try {
            $addrs4 = @([System.Net.Dns]::GetHostAddresses($dlHost) | Where-Object { $_.AddressFamily -eq [System.Net.Sockets.AddressFamily]::InterNetwork })
            if ($addrs4.Count -gt 0) { $mtuTarget = $addrs4[0].IPAddressToString }
        } catch { }
    }
    $sizes = @(1472, 1464, 1452, 1420, 1400, 1380, 1340, 1300, 1240, 1200)
    $rows = @()
    $largest = $null
    $sanity = Send-PingDf -Target $mtuTarget -PayloadSize 32 -TimeoutMs 2000
    Write-Detail ('MTU target: ' + $mtuTarget + '; 32-byte DF ping: ' + $sanity.Status)
    if ($sanity.Status -ne 'Success' -and $mtuTarget -ne '1.1.1.1') {
        $mtuTarget = '1.1.1.1'
        $sanity = Send-PingDf -Target $mtuTarget -PayloadSize 32 -TimeoutMs 2000
        Write-Detail ('Fallback target: ' + $mtuTarget + '; 32-byte DF ping: ' + $sanity.Status)
    }
    if ($sanity.Status -eq 'Success') {
        foreach ($s in $sizes) {
            $r = Send-PingDf -Target $mtuTarget -PayloadSize $s -TimeoutMs 2000
            $rtt = ''
            if ($r.Status -eq 'Success') { $rtt = [string]$r.Rtt }
            $rows += [pscustomobject]@{ PayloadBytes = $s; IPPacketBytes = ($s + 28); Status = $r.Status; RttMs = $rtt }
            if ($r.Status -eq 'Success' -and ($null -eq $largest -or $s -gt $largest)) { $largest = $s }
        }
        Write-Detail ('DF ping results to ' + $mtuTarget + ':')
        Write-Table $rows 200
        if ($null -ne $largest) {
            $script:R.MtuKnown = $true
            $script:R.MtuLargestPayload = $largest
            $script:R.MtuEstimated = $largest + 28
            Show-Info ('  Path MTU test: largest unfragmented payload ' + $largest + ' bytes (estimated path MTU ' + ($largest + 28) + ' bytes)')
        } else {
            Write-Detail 'No DF payload size succeeded; MTU test inconclusive.'
            Show-Info '  Path MTU test inconclusive (no DF ping size succeeded)' 'Yellow'
        }
    } else {
        Write-Detail 'Target does not answer DF pings; MTU test inconclusive.'
        Show-Info '  Path MTU test inconclusive (target did not answer ICMP)'
    }
}

# ---------------------------------------------------------------------------
# 7. Ping tests
# ---------------------------------------------------------------------------
Invoke-Section 'Ping tests (latency, jitter, loss)' {
    $targets = @()
    if ($script:R.Gateway) { $targets += [pscustomobject]@{ Label = 'Gateway'; Target = [string]$script:R.Gateway } }
    $targets += [pscustomobject]@{ Label = 'Internet 1.1.1.1'; Target = '1.1.1.1' }
    $targets += [pscustomobject]@{ Label = 'Internet 8.8.8.8'; Target = '8.8.8.8' }
    $pingResults = @()
    foreach ($t in $targets) {
        $pr = Invoke-PingSeries -Label $t.Label -Target $t.Target -Count $PingCount -TimeoutMs $PingTimeoutMs -GapMs 250
        $pingResults += $pr
        Write-Detail ('Ping ' + $pr.Label + ' (' + $pr.Target + '): sent=' + $pr.Sent + ' received=' + $pr.Received + ' lost=' + $pr.Lost + ' (' + $pr.LossPct + '%) min=' + $pr.MinMs + 'ms avg=' + $pr.AvgMs + 'ms max=' + $pr.MaxMs + 'ms jitter=' + $pr.JitterMs + 'ms timeouts=' + $pr.Timeouts + ' errors=' + $pr.Errors)
        $color = ''
        if ($pr.Lost -gt 0) { $color = 'Yellow' }
        Show-Info ('  Ping ' + $pr.Label + ' (' + $pr.Target + '): ' + $pr.Received + '/' + $pr.Sent + ' replies, loss ' + $pr.LossPct + '%, avg ' + $pr.AvgMs + ' ms, max ' + $pr.MaxMs + ' ms, jitter ' + $pr.JitterMs + ' ms') $color
    }
    $script:R.Pings = $pingResults
}

# ---------------------------------------------------------------------------
# 8. Traceroute
# ---------------------------------------------------------------------------
Invoke-Section 'Traceroute to 1.1.1.1' {
    if ($SkipTraceRoute) {
        Write-Detail 'Skipped (-SkipTraceRoute or -Quick).'
        return
    }
    Show-Info '  Running traceroute (up to ~15 s)...'
    $trace = Invoke-Native 'tracert.exe' @('-d', '-h', '10', '-w', '500', '1.1.1.1')
    Write-Detail $trace
    Show-Info '  Traceroute done (see report)'
}

# ---------------------------------------------------------------------------
# 9. Download test
# ---------------------------------------------------------------------------
Invoke-Section 'Download test (pause / stall / timeout detection)' {
    if ($SkipDownload) {
        Write-Detail 'Download test skipped (-SkipDownload).'
        Show-Info '  Download test skipped (-SkipDownload).'
        return
    }
    $script:R.StatsBefore = Get-AdapterStatMap
    $script:R.TcpBefore = $null
    if ($IncludeTcpStats) {
        Show-Info '  Sampling TCP retransmission counters (netstat -s; may take 1-2 minutes on some systems)...'
        $script:R.TcpBefore = Get-TcpCounters
    }
    Show-Info ('  Running ' + $Attempts + ' download attempt(s), URLs: ' + $script:DlUrl) 'Cyan'

    $downloads = @()
    for ($i = 1; $i -le $Attempts; $i++) {
        $res = Invoke-DownloadAttempt -Number $i -Url $script:DlUrl -MaxSeconds $MaxSecondsPerAttempt -StallSeconds $StallSeconds -ConnectTimeoutSeconds $ConnectTimeoutSeconds
        $downloads += $res
        $pcount = @($res.Pauses).Count
        $line = 'Attempt ' + $i + ' result: ' + $res.Outcome + '; ' + (Format-Bytes $res.Bytes) + ' in ' + $res.DurationSec + ' s; avg ' + $res.AvgMBps + ' MB/s; pauses(>=1s)=' + $pcount + '; max gap ' + $res.MaxGapSec + ' s'
        if ($res.Error) { $line += '; ' + $res.Error }
        $col = 'Green'
        if ($res.Outcome -ne 'OK' -and $res.Outcome -ne 'TIME_LIMIT') { $col = 'Red' }
        elseif ($res.Outcome -eq 'TIME_LIMIT') { $col = 'Yellow' }
        Write-Both $line $col
        if (($res.Outcome -eq 'OK' -or $res.Outcome -eq 'TIME_LIMIT') -and $i -lt $Attempts) { Start-Sleep -Milliseconds 500 }
    }
    $script:R.Downloads = $downloads

    Write-Detail ''
    Write-Detail 'Attempt summary:'
    $sumRows = @()
    foreach ($d in $downloads) {
        $sumRows += [pscustomobject]@{
            Attempt = $d.Attempt; Outcome = $d.Outcome; Bytes = $d.Bytes; Seconds = $d.DurationSec; AvgMBps = $d.AvgMBps
            FirstByteSec = $d.FirstByteSec; Pauses = @($d.Pauses).Count; MaxGapSec = $d.MaxGapSec; Error = $d.Error
        }
    }
    Write-Table $sumRows 260
    foreach ($d in $downloads) {
        Write-Detail ''
        Write-Detail ('Attempt ' + $d.Attempt + ' timeline (second:MB/s):')
        if (@($d.Timeline).Count -eq 0) {
            Write-Detail '(no data received)'
        } else {
            $parts = @()
            foreach ($t in $d.Timeline) { $parts += ([string]$t.Second + ':' + $t.MBps.ToString('0.00')) }
            Write-Detail ($parts -join '  ')
            foreach ($p in @($d.Pauses)) {
                Write-Detail ('  pause at t=' + $p.AtSec + ' s for ' + $p.Seconds + ' s (at ' + (Format-Bytes $p.TotalBytes) + ')')
            }
        }
    }
}

# ---------------------------------------------------------------------------
# 10. Counters after the download test
# ---------------------------------------------------------------------------
Invoke-Section 'Counters during the download test' {
    if ($SkipDownload -or -not $script:R.StatsBefore) {
        Write-Detail 'Skipped (download test did not run).'
        return
    }
    $after = Get-AdapterStatMap
    $rows = @()
    $bad = 0
    foreach ($name in @($script:R.StatsBefore.Keys)) {
        $b = $script:R.StatsBefore[$name]
        $a = $after[$name]
        if (-not $a) { continue }
        $recvBytes = [double](Get-Prop $a 'ReceivedBytes') - [double](Get-Prop $b 'ReceivedBytes')
        $row = [pscustomobject]@{
            Adapter = $name
            ReceivedMB = [math]::Round(($recvBytes / 1MB), 2)
            RecvDiscarded = [int64](Get-Prop $a 'ReceivedDiscardedPackets') - [int64](Get-Prop $b 'ReceivedDiscardedPackets')
            RecvErrors = [int64](Get-Prop $a 'ReceivedPacketErrors') - [int64](Get-Prop $b 'ReceivedPacketErrors')
            SendDiscarded = [int64](Get-Prop $a 'OutboundDiscardedPackets') - [int64](Get-Prop $b 'OutboundDiscardedPackets')
            SendErrors = [int64](Get-Prop $a 'OutboundPacketErrors') - [int64](Get-Prop $b 'OutboundPacketErrors')
        }
        if ($row.RecvDiscarded -gt 0 -or $row.RecvErrors -gt 0 -or $row.SendDiscarded -gt 0 -or $row.SendErrors -gt 0) { $bad++ }
        $rows += $row
    }
    $script:R.StatDeltas = $rows
    Write-Detail 'Adapter counter deltas (during download test):'
    Write-Table $rows 220
    foreach ($r in $rows) {
        Show-Info ('  NIC ' + $r.Adapter + ': ' + $r.ReceivedMB + ' MB received; discarded recv/send ' + $r.RecvDiscarded + '/' + $r.SendDiscarded + '; errors recv/send ' + $r.RecvErrors + '/' + $r.SendErrors)
    }
    $script:R.TcpDelta = $null
    if ($IncludeTcpStats -and $script:R.TcpBefore) {
        $tcpa = Get-TcpCounters
        if ($tcpa) {
            $sentD = [int64]$tcpa.Sent - [int64]$script:R.TcpBefore.Sent
            $retD = [int64]$tcpa.Retrans - [int64]$script:R.TcpBefore.Retrans
            $pct = 0.0
            if ($sentD -gt 0) { $pct = [math]::Round(100.0 * $retD / $sentD, 3) }
            $script:R.TcpDelta = [pscustomobject]@{ SegmentsSent = $sentD; Retransmitted = $retD; RetransPct = $pct }
            Write-Detail ('TCP segments sent during test: ' + $sentD + '; retransmitted: ' + $retD + ' (' + $pct + '%)')
            Show-Info ('  TCP retransmits during test: ' + $retD + ' of ' + $sentD + ' segments (' + $pct + '%)')
        } else {
            Write-Detail 'TCP retransmission counters unavailable.'
        }
    } else {
        Write-Detail 'TCP retransmission delta skipped (use -IncludeTcpStats; netstat -s can take minutes on some systems).'
    }
    Write-Detail ('Adapters with non-zero error/discard deltas: ' + $bad)
}

# ---------------------------------------------------------------------------
# 10b. File copy test (network share / SMB copy)
# ---------------------------------------------------------------------------
Invoke-Section 'File copy test (network share / SMB copy)' {
    if ([string]::IsNullOrWhiteSpace($CopySource)) {
        Write-Detail 'Skipped (no -CopySource given). Use -CopySource "<path or UNC>" to test copying a file, e.g. from Z:\software.'
        return
    }
    $statsBeforeCopy = Get-AdapterStatMap
    $resolvedSource = $CopySource
    try { $resolvedSource = (Resolve-Path -LiteralPath $CopySource -ErrorAction Stop).Path } catch { }
    $fileName = [System.IO.Path]::GetFileName(($resolvedSource -replace '/', '\').TrimEnd('\'))
    if ([string]::IsNullOrWhiteSpace($fileName)) { $fileName = 'copy-test.bin' }
    $destPath = $CopyDest
    if ([string]::IsNullOrWhiteSpace($destPath)) {
        $destPath = Join-Path (Join-Path $env:TEMP 'network-diag-copy') (([string]$PID) + '-' + $fileName)
    } elseif (Test-Path -LiteralPath $destPath -PathType Container) {
        $destPath = Join-Path $destPath $fileName
    }
    $copyRes = Invoke-FileCopyTest -SourcePath $resolvedSource -DestPath $destPath -StallSeconds $StallSeconds -MaxSeconds $CopyMaxSeconds -BufferKB $CopyBufferKB

    $wlanDuring = @()
    try {
        $wStart = $copyRes.StartTime.AddSeconds(-2)
        $wEnd = (Get-Date).AddSeconds(3)
        $wlanDuring += @(Get-WinEventSafe -Filter @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-WLAN-AutoConfig'; StartTime = $wStart; EndTime = $wEnd } -MaxEvents 200)
        $wlanDuring += @(Get-WinEventSafe -Filter @{ LogName = 'Microsoft-Windows-WLAN-AutoConfig/Operational'; StartTime = $wStart; EndTime = $wEnd } -MaxEvents 200)
    } catch { }
    $copyRes.WlanDuring = @($wlanDuring)

    $copyRes.HashExpected = ''
    $copyRes.HashMatch = $null
    if ($CopySha256 -and $copyRes.Outcome -eq 'OK') {
        $copyRes.HashExpected = $CopySha256.Trim().ToLower()
        $copyRes.HashMatch = ($copyRes.DestSha256 -eq $copyRes.HashExpected)
    }
    $script:R.CopyResult = $copyRes

    $line = 'Copy result: ' + $copyRes.Outcome + '; ' + (Format-Bytes $copyRes.Bytes) + ' of ' + (Format-Bytes $copyRes.SourceLength) + ' in ' + $copyRes.DurationSec + ' s; avg ' + $copyRes.AvgMBps + ' MB/s; pauses(>=1s)=' + @($copyRes.Pauses).Count + '; max gap ' + $copyRes.MaxGapSec + ' s'
    if ($copyRes.Error) { $line += '; ' + $copyRes.Error }
    $col = 'Green'
    if ($copyRes.Outcome -ne 'OK') { $col = 'Red' }
    elseif (@($copyRes.Pauses).Count -gt 0) { $col = 'Yellow' }
    Write-Both $line $col

    Write-Detail ''
    Write-Detail 'Copy timeline (second:MB/s):'
    if (@($copyRes.Timeline).Count -eq 0) {
        Write-Detail '(no data copied)'
    } else {
        $parts = @()
        foreach ($t in $copyRes.Timeline) { $parts += ([string]$t.Second + ':' + $t.MBps.ToString('0.00')) }
        Write-Detail ($parts -join '  ')
    }
    foreach ($p in @($copyRes.Pauses)) {
        Write-Detail ('  pause at t=' + $p.AtSec + ' s for ' + $p.Seconds + ' s (at ' + (Format-Bytes $p.TotalBytes) + ')')
    }
    if ($copyRes.WlanDuring.Count -gt 0) {
        Write-Detail ('WLAN events during copy window: ' + (($copyRes.WlanDuring | ForEach-Object { $_.TimeCreated.ToString('HH:mm:ss') + ' [' + $_.Id + '] ' + $_.ProviderName }) -join '; '))
    }
    if ($copyRes.Outcome -eq 'OK') {
        Write-Both ('  SHA-256 of copied file: ' + $copyRes.DestSha256) 'Green'
        if ($copyRes.HashExpected) {
            $hcol = 'Red'
            if ($copyRes.HashMatch) { $hcol = 'Green' }
            Write-Both ('  SHA-256 matches expected: ' + $copyRes.HashMatch) $hcol
        }
        if ($KeepCopy) {
            Show-Info ('  Copied file kept at: ' + $copyRes.Destination)
        } else {
            try { Remove-Item -LiteralPath $copyRes.Destination -Force -ErrorAction SilentlyContinue; Write-Detail 'Copied test file deleted (use -KeepCopy to keep it).' } catch { }
        }
    }
    try {
        $smb = @(Get-SmbConnection -ErrorAction Stop)
        Write-Detail 'SMB connections:'
        if ($smb.Count -eq 0) { Write-Detail '(none)' } else { Write-Detail (($smb | Format-Table -AutoSize | Out-String -Width 220).TrimEnd()) }
    } catch { Write-Detail ('SMB connection query unavailable: ' + (Get-InnerMessage $_)) }

    $statsAfterCopy = Get-AdapterStatMap
    $rows = @()
    if ($statsBeforeCopy -and $statsAfterCopy) {
        foreach ($name in @($statsBeforeCopy.Keys)) {
            $b = $statsBeforeCopy[$name]
            $a = $statsAfterCopy[$name]
            if (-not $a) { continue }
            $recvBytes = [double](Get-Prop $a 'ReceivedBytes') - [double](Get-Prop $b 'ReceivedBytes')
            $row = [pscustomobject]@{
                Adapter = $name
                ReceivedMB = [math]::Round(($recvBytes / 1MB), 2)
                RecvDiscarded = [int64](Get-Prop $a 'ReceivedDiscardedPackets') - [int64](Get-Prop $b 'ReceivedDiscardedPackets')
                RecvErrors = [int64](Get-Prop $a 'ReceivedPacketErrors') - [int64](Get-Prop $b 'ReceivedPacketErrors')
                SendDiscarded = [int64](Get-Prop $a 'OutboundDiscardedPackets') - [int64](Get-Prop $b 'OutboundDiscardedPackets')
                SendErrors = [int64](Get-Prop $a 'OutboundPacketErrors') - [int64](Get-Prop $b 'OutboundPacketErrors')
            }
            $rows += $row
        }
        $script:R.CopyStatDeltas = $rows
        Write-Detail 'Adapter counter deltas (during copy test):'
        Write-Table $rows 220
    }
}

# ---------------------------------------------------------------------------
# 11. Event logs
# ---------------------------------------------------------------------------
Invoke-Section 'Recent System event log checks' {
    $script:R.NetEvents = @(Write-EventGroup -Title 'Network / Wi-Fi / TCP warnings and errors' -MatchPattern 'Netwtw|Netwbw|Netwlv|mtkwl|mtk|MediaTek|Realtek|Rtl|e1[cdiex]|e2f|NetAdapterCx|NDIS|Tcpip|Dhcp|DnsClient|WLAN-AutoConfig|WlanSvc|RasClient|NetBT' -Hours 48 -MaxList 15)
    $script:R.StorageEvents = @(Write-EventGroup -Title 'Storage / crash / power warnings and errors' -MatchPattern 'stornvme|storahci|storport|Ntfs|volmgr|volsnap|disk|WHEA-Logger|BugCheck|Kernel-Power' -Hours 72 -Ids @(129, 1001, 41, 6008, 7, 11, 51, 153) -MaxList 15)

    Write-Detail ''
    Write-Detail '-- WLAN AutoConfig connect/disconnect events (last 48 h, all levels) --'
    $script:LastEventQueryError = ''
    $wlan = @(Get-WinEventSafe -Filter @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-WLAN-AutoConfig'; StartTime = (Get-Date).AddHours(-48) } -MaxEvents 2000)
    if ($script:LastEventQueryError) { Write-Detail ('[WLAN event query error] ' + $script:LastEventQueryError) }
    $script:R.WlanEvents = $wlan
    if ($wlan.Count -eq 0) {
        Write-Detail '(no WLAN AutoConfig events in the last 48 h)'
    } else {
        $grp = @($wlan | Group-Object Id | Sort-Object Count -Descending | Select-Object -First 12 | ForEach-Object {
                $last = ($_.Group | Sort-Object TimeCreated -Descending | Select-Object -First 1).TimeCreated
                [pscustomobject]@{ Id = $_.Name; Count = $_.Count; LastSeen = $last.ToString('yyyy-MM-dd HH:mm:ss') }
            })
        Write-Table $grp 200
        Write-Detail 'Most recent WLAN events:'
        foreach ($e in @($wlan | Sort-Object TimeCreated -Descending | Select-Object -First 12)) {
            $msg = ''
            try { $msg = [string]$e.Message } catch { }
            $msg = ($msg -replace '\s+', ' ').Trim()
            if ($msg.Length -gt 200) { $msg = $msg.Substring(0, 200) + '...' }
            Write-Detail ('  ' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '  ' + $e.LevelDisplayName + '  [' + $e.Id + ']  ' + $msg)
        }
    }
    Write-Detail ''
    Write-Detail '-- WLAN AutoConfig connect/disconnect events, Operational channel (last 48 h, all levels) --'
    $script:LastEventQueryError = ''
    $wlanOp = @(Get-WinEventSafe -Filter @{ LogName = 'Microsoft-Windows-WLAN-AutoConfig/Operational'; StartTime = (Get-Date).AddHours(-48) } -MaxEvents 2000)
    if ($script:LastEventQueryError) { Write-Detail ('[WLAN operational query error] ' + $script:LastEventQueryError) }
    $script:R.WlanOperationalEvents = $wlanOp
    if ($wlanOp.Count -eq 0) {
        Write-Detail '(no WLAN AutoConfig Operational events in the last 48 h, or channel unavailable)'
    } else {
        $grpOp = @($wlanOp | Group-Object Id | Sort-Object Count -Descending | Select-Object -First 12 | ForEach-Object {
                $last = ($_.Group | Sort-Object TimeCreated -Descending | Select-Object -First 1).TimeCreated
                [pscustomobject]@{ Id = $_.Name; Count = $_.Count; LastSeen = $last.ToString('yyyy-MM-dd HH:mm:ss') }
            })
        Write-Table $grpOp 200
        Write-Detail 'Most recent Operational events:'
        foreach ($e in @($wlanOp | Sort-Object TimeCreated -Descending | Select-Object -First 12)) {
            $msg = ''
            try { $msg = [string]$e.Message } catch { }
            $msg = ($msg -replace '\s+', ' ').Trim()
            if ($msg.Length -gt 200) { $msg = $msg.Substring(0, 200) + '...' }
            Write-Detail ('  ' + $e.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss') + '  ' + $e.LevelDisplayName + '  [' + $e.Id + ']  ' + $msg)
        }
    }
    Show-Info ('  Event log checks done: network=' + @($script:R.NetEvents).Count + ', storage/crash=' + @($script:R.StorageEvents).Count + ', WLAN(System)=' + $wlan.Count + ', WLAN(Operational)=' + $wlanOp.Count)
}

# ---------------------------------------------------------------------------
# 12. Findings
# ---------------------------------------------------------------------------
Invoke-Section 'FINDINGS AND LIKELY CAUSES (based only on this run)' {
    $dl = @($script:R.Downloads)
    $failedOutcomes = @('STALLED', 'CONNECT_TIMEOUT', 'CONNECT_FAILED', 'TRUNCATED', 'HTTP_ERROR', 'ERROR')
    $failed = @($dl | Where-Object { $failedOutcomes -contains $_.Outcome })
    if ($SkipDownload -or $dl.Count -eq 0) {
        Add-Finding 'INFO' 'Download test was skipped; run again without -SkipDownload to test transfers.'
    } elseif ($failed.Count -gt 0) {
        foreach ($f in $failed) {
            Add-Finding 'HIGH' ('Download problem reproduced: attempt ' + $f.Attempt + ' ended ' + $f.Outcome + ' after ' + (Format-Bytes $f.Bytes) + ' in ' + $f.DurationSec + ' s; pauses before failure: ' + @($f.Pauses).Count + '; ' + $f.Error)
        }
    } else {
        $pauseAttempts = @($dl | Where-Object { @($_.Pauses).Count -gt 0 })
        if ($pauseAttempts.Count -gt 0) {
            foreach ($p in $pauseAttempts) {
                $ps = @($p.Pauses | ForEach-Object { $_.Seconds.ToString() + 's at t=' + $_.AtSec + 's' }) -join ', '
                Add-Finding 'WARN' ('Download completed with pauses (stutter): attempt ' + $p.Attempt + ' had ' + @($p.Pauses).Count + ' pause(s) >= 1 s (' + $ps + '); max gap ' + $p.MaxGapSec + ' s.')
            }
            Add-Finding 'WARN' 'Transfers stuttered but did not fully hang during this run; run again several times or with -Url <failing URL>.'
        } else {
            $okCount = @($dl | Where-Object { $_.Outcome -eq 'OK' }).Count
            Add-Finding 'OK' ('No download fault reproduced: ' + $okCount + ' of ' + $dl.Count + ' attempt(s) completed with no pause >= 1 s. Run during the problem or pass -Url "<your failing URL>".')
        }
    }

    $cr = $script:R.CopyResult
    if ($cr) {
        if ($cr.Outcome -eq 'OK') {
            if (@($cr.Pauses).Count -gt 0) {
                $cps = @($cr.Pauses | ForEach-Object { $_.Seconds.ToString() + 's at t=' + $_.AtSec + 's' }) -join ', '
                Add-Finding 'WARN' ('File copy completed with pauses (stutter): ' + @($cr.Pauses).Count + ' pause(s) >= 1 s (' + $cps + '); max gap ' + $cr.MaxGapSec + ' s; avg ' + $cr.AvgMBps + ' MB/s; ' + (Format-Bytes $cr.Bytes) + ' in ' + $cr.DurationSec + ' s.')
            } else {
                Add-Finding 'OK' ('File copy completed: ' + (Format-Bytes $cr.Bytes) + ' in ' + $cr.DurationSec + ' s (avg ' + $cr.AvgMBps + ' MB/s), no pause >= 1 s, max gap ' + $cr.MaxGapSec + ' s.')
            }
            if ($cr.HashExpected -and -not $cr.HashMatch) {
                Add-Finding 'WARN' ('Copied file SHA-256 does not match expected: got ' + $cr.DestSha256 + ' expected ' + $cr.HashExpected + '.')
            } elseif ($cr.HashExpected -and $cr.HashMatch) {
                Add-Finding 'OK' 'Copied file SHA-256 matches the expected hash.'
            }
        } else {
            Add-Finding 'HIGH' ('File copy test failed: ' + $cr.Outcome + ' after ' + (Format-Bytes $cr.Bytes) + ' of ' + (Format-Bytes $cr.SourceLength) + ' in ' + $cr.DurationSec + ' s; pauses before failure: ' + @($cr.Pauses).Count + '; ' + $cr.Error)
        }
        $wlanDuring = @($cr.WlanDuring)
        $modStops = @($wlanDuring | Where-Object { ([string]$_.ProviderName -match 'WLAN-AutoConfig') -and ([int]$_.Id -eq 10002) })
        $modEvents = @($wlanDuring | Where-Object { ([string]$_.ProviderName -match 'WLAN-AutoConfig') -and ([int]$_.Id -in @(10001, 10002, 8001, 8002, 8003)) })
        if ($modStops.Count -gt 0) {
            $me = @($modEvents | ForEach-Object { $_.TimeCreated.ToString('HH:mm:ss') + ' [' + $_.Id + ']' }) -join ', '
            Add-Finding 'WARN' ('WLAN Extensibility Module / Wi-Fi events during the copy window: ' + $me + '. A module stop/restart during the copy points at the Wi-Fi driver (mtkihvx.dll on MediaTek).')
        }
    }

    $pings = @($script:R.Pings)
    $gw = @($pings | Where-Object { $_.Label -eq 'Gateway' })
    if ($gw.Count -gt 0) {
        $g = $gw[0]
        if ($g.Lost -gt 0 -or $g.MaxMs -gt 100) {
            Add-Finding 'WARN' ('Gateway ping is not clean: loss ' + $g.LossPct + '%, max ' + $g.MaxMs + ' ms, jitter ' + $g.JitterMs + ' ms -> local link (Wi-Fi signal/driver, cable, switch/router) may be dropping frames.')
        } else {
            Add-Finding 'OK' ('Gateway ping clean: ' + $g.Received + '/' + $g.Sent + ' replies, max ' + $g.MaxMs + ' ms, jitter ' + $g.JitterMs + ' ms.')
        }
    }
    $inet = @($pings | Where-Object { $_.Label -like 'Internet*' })
    foreach ($p in $inet) {
        if ($p.Lost -gt 0 -or $p.MaxMs -gt 250) {
            Add-Finding 'WARN' ('Ping to ' + $p.Target + ' showed problems: loss ' + $p.LossPct + '%, max ' + $p.MaxMs + ' ms, timeouts ' + $p.Timeouts + '.')
        }
    }
    if ($inet.Count -gt 0 -and @($inet | Where-Object { $_.Lost -gt 0 }).Count -eq 0) {
        Add-Finding 'OK' ('Internet ping clean: no loss to ' + (($inet | ForEach-Object { $_.Target }) -join ', ') + '.')
    }

    $sd = @($script:R.StatDeltas)
    $errRows = @($sd | Where-Object { $_.RecvDiscarded -gt 0 -or $_.RecvErrors -gt 0 -or $_.SendDiscarded -gt 0 -or $_.SendErrors -gt 0 })
    if ($errRows.Count -gt 0) {
        foreach ($r in $errRows) {
            Add-Finding 'WARN' ('NIC counters increased during test on ' + $r.Adapter + ': recv discarded ' + $r.RecvDiscarded + ', recv errors ' + $r.RecvErrors + ', send discarded ' + $r.SendDiscarded + ', send errors ' + $r.SendErrors + '.')
        }
    } elseif ($sd.Count -gt 0) {
        Add-Finding 'OK' 'NIC error/discard counters did not increase during the download test.'
    }
    $td = $script:R.TcpDelta
    if ($td) {
        if ($td.SegmentsSent -gt 0) {
            if ($td.RetransPct -ge 0.5) {
                Add-Finding 'WARN' ('TCP retransmitted ' + $td.Retransmitted + ' of ' + $td.SegmentsSent + ' segments (' + $td.RetransPct + '%) during the test -> loss/retransmission is occurring on the path.')
            } else {
                Add-Finding 'INFO' ('TCP retransmitted ' + $td.Retransmitted + ' of ' + $td.SegmentsSent + ' segments (' + $td.RetransPct + '%) during the test.')
            }
        }
    }

    $dns = @($script:R.DnsLookups)
    $dnsBad = @($dns | Where-Object { (-not $_.Ok) -or $_.Ms -gt 1000 })
    foreach ($d in $dnsBad) {
        if (-not $d.Ok) { Add-Finding 'WARN' ('DNS lookup failed for ' + $d.Name + ' (' + $d.Type + '): ' + $d.Error) }
        else { Add-Finding 'WARN' ('Slow DNS lookup for ' + $d.Name + ': ' + $d.Ms + ' ms.') }
    }
    if ($dns.Count -gt 0 -and $dnsBad.Count -eq 0) { Add-Finding 'OK' 'DNS lookups succeeded quickly.' }

    $tcp = @($script:R.TcpTests)
    foreach ($t in @($tcp | Where-Object { -not $_.Ok })) {
        Add-Finding 'WARN' ('TCP connect failed: ' + $t.Label + ' - ' + $t.Error)
    }
    $v6ok = @($tcp | Where-Object { $_.Label -match 'IPv6' -and $_.Ok }).Count
    $v6fail = @($tcp | Where-Object { $_.Label -match 'IPv6' -and -not $_.Ok }).Count
    if ($v6fail -gt 0 -and $v6ok -eq 0) {
        Add-Finding 'INFO' 'IPv6 TCP connect failed (IPv4 results are listed above). Broken IPv6 can cause long stalls in apps that try IPv6 first.'
    }

    if ($script:R.MtuKnown) {
        if ($script:R.MtuLargestPayload -lt 1472) {
            Add-Finding 'WARN' ('Path MTU appears reduced: largest unfragmented payload ' + $script:R.MtuLargestPayload + ' bytes (estimated MTU ' + $script:R.MtuEstimated + '). Small packets work while large transfers stall or time out; MTU/PMTUD problem possible.')
        } else {
            Add-Finding 'OK' ('Path MTU test passed at 1472-byte payload (1500-byte packets).')
        }
    } else {
        Add-Finding 'INFO' 'Path MTU test inconclusive (ICMP/DF ping not answered).'
    }

    if ($script:R.PrimaryIsWifi) {
        $sig = $script:R.WifiSignal
        $pa = $script:R.PrimaryAdapter
        $desc = 'unknown adapter'
        if ($pa) { $desc = [string]$pa.InterfaceDescription + ', driver ' + [string]$pa.DriverProvider + ' ' + [string]$pa.DriverVersion + ' (' + [string]$pa.DriverDate + ')' }
        $sigText = 'unknown'
        if ($null -ne $sig) { $sigText = [string]$sig + '%' }
        Add-Finding 'INFO' ('Active link is Wi-Fi: ' + $desc + '; signal ' + $sigText + '.')
        if ($null -ne $sig -and $sig -lt 50) {
            Add-Finding 'WARN' ('Wi-Fi signal is weak (' + $sig + '%). Weak signal causes stalls and retries.')
        }
        if ($pa -and (([string]$pa.DriverProvider -match 'MediaTek|MTK') -or ([string]$pa.InterfaceDescription -match 'MediaTek|MTK|MT79'))) {
            Add-Finding 'WARN' 'Wi-Fi adapter is MediaTek. MediaTek Wi-Fi drivers have had stability problems on Windows 11 mini PCs (the Morefine here had missing/outdated MediaTek Wi-Fi drivers). Check/update the driver and run the same test on Ethernet for comparison.'
        }
        if ($pa) {
            try {
                $pd = [datetime]$pa.DriverDate
                if ($pd -lt (Get-Date).AddYears(-2)) { Add-Finding 'INFO' ('Wi-Fi driver is old (dated ' + $pd.ToString('yyyy-MM-dd') + ').') }
            } catch { }
        }
    } elseif ($script:R.PrimaryAdapter) {
        Add-Finding 'INFO' ('Active link is not Wi-Fi: ' + [string]$script:R.PrimaryAdapter.InterfaceDescription + ' (' + [string]$script:R.PrimaryAdapter.LinkSpeed + ').')
    }

    $wlanOpEv = @($script:R.WlanOperationalEvents)
    if ($wlanOpEv.Count -gt 0) {
        $c8001 = @($wlanOpEv | Where-Object { [int]$_.Id -eq 8001 }).Count
        $c8002 = @($wlanOpEv | Where-Object { [int]$_.Id -eq 8002 }).Count
        $c8003 = @($wlanOpEv | Where-Object { [int]$_.Id -eq 8003 }).Count
        if ($c8002 -gt 0 -or $c8001 -gt 2 -or $c8003 -gt 2) {
            Add-Finding 'WARN' ('Wi-Fi connect events in last 48 h (Operational channel): connected ' + $c8001 + ', failed ' + $c8002 + ', disconnected ' + $c8003 + ' (roaming or drops).')
        } else {
            Add-Finding 'INFO' ('Wi-Fi connect events in last 48 h (Operational channel): connected ' + $c8001 + ', failed ' + $c8002 + ', disconnected ' + $c8003 + '.')
        }
    } else {
        $wlanEv = @($script:R.WlanEvents)
        if ($wlanEv.Count -gt 0) {
            Add-Finding 'INFO' ('WLAN AutoConfig System-log events in last 48 h: ' + $wlanEv.Count + ' (Operational channel connect/disconnect events unavailable).')
        }
    }

    $storEv = @($script:R.StorageEvents)
    if ($storEv.Count -gt 0) {
        $sr = @($storEv | Where-Object { [int]$_.Id -eq 129 }).Count
        $bc = @($storEv | Where-Object { [string]$_.ProviderName -match 'BugCheck' }).Count
        $kp = @($storEv | Where-Object { [string]$_.ProviderName -match 'Kernel-Power' -and [int]$_.Id -eq 41 }).Count
        $whea = @($storEv | Where-Object { [string]$_.ProviderName -match 'WHEA-Logger' }).Count
        $crit = $sr + $bc + $kp + $whea
        if ($crit -gt 0) {
            Add-Finding 'WARN' ('Recent storage/crash events in last 72 h: storage resets(129)=' + $sr + ', BugCheck=' + $bc + ', Kernel-Power 41=' + $kp + ', WHEA=' + $whea + ', total matching=' + $storEv.Count + '. NVMe controller resets or bugchecks freeze disk I/O and can stall downloads too (known issue on the Morefine mini PC).')
        } else {
            Add-Finding 'INFO' ('Storage/disk warnings in last 72 h: ' + $storEv.Count + ' matching events, none of type 129/BugCheck/Kernel-Power 41/WHEA.')
        }
    }

    $netEv = @($script:R.NetEvents)
    if ($netEv.Count -gt 0) {
        $top = @($netEv | Group-Object { [string]$_.ProviderName + ' Id ' + $_.Id } | Sort-Object Count -Descending | Select-Object -First 5 | ForEach-Object { $_.Name + ' x' + $_.Count }) -join '; '
        Add-Finding 'WARN' ('Network adapter/driver/TCP warnings or errors in last 48 h: ' + $netEv.Count + ' events (' + $top + ').')
    } else {
        Add-Finding 'OK' 'No network adapter/TCP warnings or errors in the System log in the last 48 h.'
    }

    $prob = @($script:R.ProblemDevices)
    if ($prob.Count -gt 0) {
        $names = @($prob | ForEach-Object { [string]$_.Class + ': ' + [string]$_.FriendlyName + ' [' + [string]$_.Status + ']' }) -join '; '
        Add-Finding 'WARN' ('Problem devices present: ' + $names)
    }
    $filters = @($script:R.FilterBindings)
    if ($filters.Count -gt 0) {
        Add-Finding 'INFO' ('Third-party filter drivers bound to adapters: ' + ($filters -join '; ') + '. VPN/antivirus/filter drivers can stall TCP.')
    }
    if ($script:R.ProxyEnabled) {
        Add-Finding 'INFO' ('A proxy is configured (ProxyServer=[' + $script:R.ProxyServer + '], AutoConfigURL=[' + $script:R.ProxyPac + ']); it is part of the download path.')
    }
    if ($script:R.PowerOffAdapter) {
        Add-Finding 'INFO' ('Windows is allowed to turn off adapter "' + $script:R.PowerOffAdapter + '" to save power.')
    }

    if ($script:Findings.Count -eq 0) { Add-Finding 'INFO' 'No specific findings were generated.' }
    foreach ($f in $script:Findings) {
        $line = ('[' + $f.Level + ']').PadRight(8) + ' ' + $f.Text
        $color = ''
        if ($f.Level -eq 'HIGH') { $color = 'Red' }
        elseif ($f.Level -eq 'WARN') { $color = 'Yellow' }
        elseif ($f.Level -eq 'OK') { $color = 'Green' }
        elseif ($f.Level -eq 'INFO') { $color = 'Gray' }
        Write-Both $line $color
    }
}

Write-Both ''
Write-Both ('Run finished: ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz') + ' (elapsed ' + [int]((Get-Date) - $runStart).TotalSeconds + ' s)')
Write-Both '== END OF REPORT =='
Show-Info ''
Show-Info ('Report saved to: ' + $script:ReportPath) 'Green'
Show-Info 'Copy that .txt file back for review.'
exit 0
