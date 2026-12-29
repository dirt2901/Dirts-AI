<#
.SYNOPSIS
  Second-stage evidence collector for the Morefine 0x133 crash investigation (files for WinDbg
  analysis and full event logs).

.DESCRIPTION
  Creates a single evidence folder next to this script (Morefine-evidence-YYYYMMDD-HHMMSS by
  default) containing:
    Minidumps\              all C:\Windows\Minidump\*.dmp files
    MEMORY.DMP              copied only if present and <= MaxDumpMB
    LiveKernelReports\      all small *.dmp files (AMD_WATCHDOG, WATCHDOG, etc.) preserving relative paths
    EventLogs\              System, Application and storage/kernel/update channels exported as .evtx
    EVIDENCE-MANIFEST.txt   what was copied/skipped/failed, sizes, SHA-256, timestamps

  Read-only on the system: only reads dumps/logs and writes the evidence folder.
  Run as administrator so C:\Windows\Minidump, C:\Windows\LiveKernelReports and wevtutil work.

.PARAMETER OutputDirectory
  Folder to create/use for the evidence. Defaults to next to this script.

.PARAMETER MaxDumpMB
  Skip any single dump file larger than this many MB (default 250). Skipped files are listed in
  the manifest with path and size.

.EXAMPLE
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\collect-morefine-evidence.ps1
#>
[CmdletBinding()]
param(
    [string]$OutputDirectory,
    [int]$MaxDumpMB = 250
)

$ErrorActionPreference = 'Continue'
$ProgressPreference = 'SilentlyContinue'

if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    if ($PSScriptRoot) { $base = $PSScriptRoot } else { $base = (Get-Location).Path }
    $OutputDirectory = Join-Path $base ('Morefine-evidence-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
}
try {
    if (-not (Test-Path -LiteralPath $OutputDirectory)) {
        New-Item -ItemType Directory -Path $OutputDirectory -Force -ErrorAction Stop | Out-Null
    }
    $OutputDirectory = (Resolve-Path -LiteralPath $OutputDirectory -ErrorAction Stop).Path
} catch {
    Write-Host ('ERROR: cannot create output folder "' + $OutputDirectory + '": ' + $_.Exception.Message)
    exit 1
}

$script:Admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
$script:ManifestPath = Join-Path $OutputDirectory 'EVIDENCE-MANIFEST.txt'
$script:MaxBytes = [int64]$MaxDumpMB * 1MB
$script:CountCopied = 0
$script:CountSkipped = 0
$script:CountErrors = 0

function Add-Manifest {
    param([string]$Line)
    Add-Content -LiteralPath $script:ManifestPath -Value $Line -Encoding UTF8
}
function Write-Step {
    param([string]$Text)
    Write-Host ('  ' + $Text)
}
function Copy-EvidenceFile {
    param([string]$SourcePath, [string]$DestinationPath, [string]$Category)
    try {
        $src = Get-Item -LiteralPath $SourcePath -ErrorAction Stop
        if ($src.Length -gt $script:MaxBytes) {
            Add-Manifest ('SKIPPED-LARGE | ' + $Category + ' | ' + $SourcePath + ' | ' + [math]::Round($src.Length / 1MB, 1) + ' MB | mtime ' + $src.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'))
            $script:CountSkipped++
            return $false
        }
        $destDir = Split-Path -Parent $DestinationPath
        if (-not (Test-Path -LiteralPath $destDir)) {
            New-Item -ItemType Directory -Path $destDir -Force -ErrorAction Stop | Out-Null
        }
        Copy-Item -LiteralPath $src.FullName -Destination $DestinationPath -Force -ErrorAction Stop
        $hash = (Get-FileHash -LiteralPath $DestinationPath -Algorithm SHA256 -ErrorAction Stop).Hash.ToLower()
        $dst = Get-Item -LiteralPath $DestinationPath -ErrorAction Stop
        Add-Manifest ('COPIED | ' + $Category + ' | ' + $SourcePath + ' -> ' + $DestinationPath + ' | ' + $dst.Length + ' bytes | sha256 ' + $hash + ' | mtime ' + $src.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'))
        $script:CountCopied++
        return $true
    } catch {
        Add-Manifest ('ERROR | ' + $Category + ' | ' + $SourcePath + ' | ' + $_.Exception.Message)
        $script:CountErrors++
        return $false
    }
}

$os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
$cs = Get-CimInstance Win32_ComputerSystem -ErrorAction SilentlyContinue
Add-Manifest 'Morefine crash evidence collection - manifest'
Add-Manifest ('Started          : ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz'))
Add-Manifest ('Computer / User  : ' + $env:COMPUTERNAME + ' / ' + $env:USERNAME)
Add-Manifest ('Running as admin : ' + $script:Admin)
if ($os) { Add-Manifest ('OS               : ' + $os.Caption + ' build ' + $os.BuildNumber) }
if ($cs) { Add-Manifest ('Model            : ' + $cs.Manufacturer + ' / ' + $cs.Model) }
Add-Manifest ('Output folder    : ' + $OutputDirectory)
Add-Manifest ('Max single dump  : ' + $MaxDumpMB + ' MB (larger files are listed as SKIPPED-LARGE, not copied)')
Add-Manifest ''
if (-not $script:Admin) {
    Add-Manifest 'WARNING: not running as administrator. C:\Windows\Minidump, C:\Windows\LiveKernelReports and some event exports may fail.'
    Add-Manifest '         Re-run Collect-Morefine-Evidence.bat and accept the UAC prompt for the full evidence set.'
    Add-Manifest ''
}

Write-Host 'Morefine evidence collector (stage 2 - WinDbg files + event logs)'
Write-Host ('Output folder: ' + $OutputDirectory)
Write-Host ('Running as administrator: ' + $script:Admin)

# --- Crash dump configuration -----------------------------------------------------------------
Write-Step 'reading crash dump configuration...'
Add-Manifest '--- CrashControl registry values ---'
$minidumpDir = Join-Path $env:SystemRoot 'Minidump'
$dumpFile = Join-Path $env:SystemRoot 'MEMORY.DMP'
try {
    $cc = Get-ItemProperty -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl' -ErrorAction Stop
    foreach ($n in @('CrashDumpEnabled', 'DumpFile', 'MinidumpDir', 'DumpFileSize', 'AutoReboot', 'LogEvent', 'Overwrite', 'IgnorePagefileSize', 'AlwaysKeepMemoryDump', 'DedicatedDumpFile', 'MinidumpsCount', 'DumpFilters')) {
        if ($cc.PSObject.Properties.Name -contains $n) {
            $val = $cc.PSObject.Properties[$n].Value
            Add-Manifest ('  ' + $n + ' = ' + $val)
            if ($n -eq 'MinidumpDir' -and -not [string]::IsNullOrWhiteSpace([string]$val)) { $minidumpDir = [string]$val }
            if ($n -eq 'DumpFile' -and -not [string]::IsNullOrWhiteSpace([string]$val)) { $dumpFile = [string]$val }
        } else {
            Add-Manifest ('  ' + $n + ' = (not set)')
        }
    }
} catch {
    Add-Manifest ('  ERROR reading CrashControl: ' + $_.Exception.Message)
    $script:CountErrors++
}
Add-Manifest ''

# --- Minidumps ---------------------------------------------------------------------------------
Write-Host 'Collecting minidumps...'
Add-Manifest ('--- Minidumps (' + $minidumpDir + ') ---')
$miniFiles = @()
try {
    $miniFiles = @(Get-ChildItem -LiteralPath $minidumpDir -Filter '*.dmp' -File -ErrorAction Stop | Sort-Object LastWriteTime -Descending)
} catch {
    Add-Manifest ('ERROR listing minidump folder: ' + $_.Exception.Message + ' - run as administrator')
    $script:CountErrors++
}
if ($miniFiles.Count -eq 0 -and $script:CountErrors -eq 0) { Add-Manifest '(no .dmp files found)' }
foreach ($f in $miniFiles) {
    $dest = Join-Path (Join-Path $OutputDirectory 'Minidumps') $f.Name
    if (Copy-EvidenceFile -SourcePath $f.FullName -DestinationPath $dest -Category 'Minidump') {
        Write-Host ('  copied minidump: ' + $f.Name + ' (' + [math]::Round($f.Length / 1KB, 1) + ' KB, ' + $f.LastWriteTime.ToString('yyyy-MM-dd HH:mm') + ')')
    }
}
Add-Manifest ''

# --- MEMORY.DMP --------------------------------------------------------------------------------
Add-Manifest ('--- Kernel dump file (' + $dumpFile + ') ---')
if (Test-Path -LiteralPath $dumpFile -PathType Leaf) {
    $destMem = Join-Path $OutputDirectory ([System.IO.Path]::GetFileName($dumpFile))
    if (Copy-EvidenceFile -SourcePath $dumpFile -DestinationPath $destMem -Category 'MemoryDmp') { Write-Host '  copied MEMORY.DMP' }
    else { Write-Host '  MEMORY.DMP skipped (see manifest)' }
} else {
    Add-Manifest ('(no dump file at ' + $dumpFile + ')')
}
Add-Manifest ''

# --- LiveKernelReports -------------------------------------------------------------------------
Write-Host 'Collecting LiveKernelReports dumps (AMD_WATCHDOG, WATCHDOG, ...)...'
Add-Manifest '--- LiveKernelReports ---'
$lkrRoot = Join-Path $env:SystemRoot 'LiveKernelReports'
if (Test-Path -LiteralPath $lkrRoot) {
    $lkrFiles = @()
    try {
        $lkrFiles = @(Get-ChildItem -LiteralPath $lkrRoot -Filter '*.dmp' -File -Recurse -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending)
    } catch { }
    if ($lkrFiles.Count -eq 0) { Add-Manifest '(no .dmp files found or folder not readable)' }
    foreach ($f in $lkrFiles) {
        $rel = $f.FullName.Substring($lkrRoot.Length).TrimStart('\')
        $dest = Join-Path (Join-Path $OutputDirectory 'LiveKernelReports') $rel
        if (Copy-EvidenceFile -SourcePath $f.FullName -DestinationPath $dest -Category 'LiveKernelReport') {
            Write-Host ('  copied live dump: ' + $rel + ' (' + [math]::Round($f.Length / 1MB, 2) + ' MB, ' + $f.LastWriteTime.ToString('yyyy-MM-dd HH:mm') + ')')
        } else {
            Write-Host ('  skipped/error: ' + $rel + ' (' + [math]::Round($f.Length / 1MB, 1) + ' MB) - see manifest')
        }
    }
} else {
    Add-Manifest ('LiveKernelReports folder not found: ' + $lkrRoot)
}
Add-Manifest ''

# --- Event logs --------------------------------------------------------------------------------
Write-Host 'Exporting event logs...'
Add-Manifest '--- Event logs (wevtutil epl) ---'
$evtxDir = Join-Path $OutputDirectory 'EventLogs'
New-Item -ItemType Directory -Path $evtxDir -Force -ErrorAction SilentlyContinue | Out-Null
$channels = @(
    'System',
    'Application',
    'Microsoft-Windows-Kernel-PnP/Configuration',
    'Microsoft-Windows-StorPort/Operational',
    'Microsoft-Windows-Ntfs/Operational',
    'Microsoft-Windows-WindowsUpdateClient/Operational'
)
foreach ($ch in $channels) {
    $safe = ($ch -replace '[\\/:*?"<>|]', '_')
    $dest = Join-Path $evtxDir ($safe + '.evtx')
    try {
        $out = & wevtutil.exe epl $ch $dest /ow:true 2>&1
        $code = $LASTEXITCODE
        if ($code -eq 0 -and (Test-Path -LiteralPath $dest)) {
            $fi = Get-Item -LiteralPath $dest
            $hash = (Get-FileHash -LiteralPath $dest -Algorithm SHA256 -ErrorAction SilentlyContinue).Hash.ToLower()
            Add-Manifest ('COPIED | EventLog | ' + $ch + ' -> ' + $dest + ' | ' + $fi.Length + ' bytes | sha256 ' + $hash)
            $script:CountCopied++
            Write-Host ('  exported log: ' + $ch + ' (' + [math]::Round($fi.Length / 1MB, 1) + ' MB)')
        } else {
            $msg = ($out | Out-String).Trim() -replace '\r?\n', ' '
            Add-Manifest ('ERROR | EventLog | ' + $ch + ' | exit ' + $code + ' | ' + $msg)
            $script:CountErrors++
            Write-Host ('  not exported: ' + $ch + ' (not enabled or unavailable)')
        }
    } catch {
        Add-Manifest ('ERROR | EventLog | ' + $ch + ' | ' + $_.Exception.Message)
        $script:CountErrors++
    }
}
Add-Manifest ''

# --- Finish ------------------------------------------------------------------------------------
Add-Manifest '--- Summary ---'
Add-Manifest ('Copied items : ' + $script:CountCopied)
Add-Manifest ('Skipped large: ' + $script:CountSkipped)
Add-Manifest ('Errors       : ' + $script:CountErrors)
Add-Manifest ('Finished     : ' + (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz'))
Add-Manifest ''
Add-Manifest 'Bring this entire folder back (copy it to the GEEKOM workspace). It contains the dumps,'
Add-Manifest 'LiveKernelReports and event logs needed for WinDbg !analyze -v.'
Add-Manifest 'If the folder is on a shared drive already visible to the GEEKOM, just tell Chief its path.'

Write-Host ''
Write-Host ('Evidence folder: ' + $OutputDirectory)
Write-Host ('Manifest       : ' + $script:ManifestPath)
Write-Host ('Copied ' + $script:CountCopied + ' item(s); skipped-large ' + $script:CountSkipped + '; errors ' + $script:CountErrors + '.')
