#Requires -Version 5.1
<#
.SYNOPSIS
    Install or update Finder on Windows from the GitHub repository.

.DESCRIPTION
    Checks for Fossil (2.26+). If Fossil is missing or too old, asks permission
    before installing it (winget first, verified official download fallback).

    If Finder is already installed, the installer finds the existing install
    folder and works there. If Finder is not installed, it asks for a folder to
    create/install into.

    Downloads the selected GitHub branch archive (no Git required) and copies
    all repository files into the Finder folder. A marker file, install.json,
    records the installed files and install details so future runs can find
    and update the installation without touching unrelated user files.

.PARAMETER InstallDir
    Explicit target folder. Without it, the installer detects an existing
    Finder install or asks for a folder when none exists.

.PARAMETER Repo
    GitHub repository URL (default https://github.com/dirt2901/Dirts-AI).

.PARAMETER Branch
    Branch to install (default finder).

.PARAMETER PythonPath
    Explicit path to a supported Python executable (version 3.9+). Useful for
    testing or when Python is installed in a nonstandard location.

.PARAMETER FossilPath
    Explicit path to a supported Fossil executable (version 2.26+). Useful for
    testing or when Fossil is installed in a nonstandard location.

.PARAMETER RegistryKey
    Per-user registry key used to remember the install folder (default
    HKCU:\Software\Finder). Mostly useful for isolated tests.

.PARAMETER Yes
    Accept the default answer for prerequisite install/upgrade prompts (the
    default is Yes for required prerequisites). The install folder must still
    be supplied with -InstallDir or chosen interactively.

.PARAMETER Help
    Show usage and exit.

.EXAMPLE
    .\install.ps1

.EXAMPLE
    .\install.ps1 -InstallDir C:\Tools\Finder

.EXAMPLE
    .\install.ps1 -FossilPath C:\Tools\Fossil\fossil.exe

.EXAMPLE
    .\install.ps1 -PythonPath C:\Python312\python.exe
#>
[CmdletBinding()]
param(
    [string]$InstallDir = '',
    [string]$Repo = 'https://github.com/dirt2901/Dirts-AI',
    [string]$Branch = 'finder',
    [string]$PythonPath = '',
    [string]$FossilPath = '',
    [string]$RegistryKey = 'HKCU:\Software\Finder',
    [switch]$Yes,
    [switch]$Help
)

$ErrorActionPreference = 'Stop'
$script:AssumeYes = [bool]$Yes

$MinimumPythonVersion = [version]'3.9'
$PythonFallbackVersion = '3.12.10'
$PythonFallbackUrl = 'https://www.python.org/ftp/python/3.12.10/python-3.12.10-amd64.exe'
$PythonFallbackSha256 = '67b5635e80ea51072b87941312d00ec8927c4db9ba18938f7ad2d27b328b95fb'
$MinimumFossilVersion = [version]'2.26'
$FossilFallbackVersion = '2.28'
$FossilFallbackUrl = 'https://fossil-scm.org/home/uv/fossil-w64-2.28.zip'
$FossilFallbackSha256 = '51283885e86aee10c5e9a8936d852f94d7391db5daf590faf1de4bae9eac7dae'
$MarkerName = 'install.json'

function Show-Usage {
    Write-Host @"
Finder installer (Windows PowerShell 5.1+)

Usage:
  .\install.ps1 [-InstallDir <folder>] [-Branch finder] [-Repo <url>]
                [-PythonPath <python.exe>] [-FossilPath <fossil.exe>] [-Yes]

Behavior:
  - Checks every required prerequisite (currently Python 3.9+ and Fossil
    2.26+) before installing Finder. Add future prerequisites to the
    $requirements list in this script.
  - If a prerequisite is missing or too old, asks permission before installing
    it (winget first, checksum-verified official download fallback). -Yes
    accepts the default-yes answer for prerequisite prompts.
  - Reports optional archive-listener tools (bsdtar, 7z/7zz, unrar).
  - Finds an existing Finder install (recorded location or default folder)
    and uses it; otherwise asks for a folder to create/install into.
  - Downloads all files from the GitHub branch archive into that folder.
  - Creates install.json to track managed files and prerequisite paths;
    unrelated user files in an existing installation are preserved.

No Git is required; GitHub's branch .zip archive is downloaded.
"@
}

if ($Help) { Show-Usage; exit 0 }

function Read-Answer {
    param([string]$Prompt)
    Write-Host -NoNewline $Prompt
    try { $line = [Console]::In.ReadLine() } catch { return $null }
    if ($null -eq $line) { Write-Host ''; return $null }
    return $line.Trim()
}

function Ask-YesNo {
    param([string]$Question, [bool]$DefaultYes = $false)
    if ($script:AssumeYes) { return $DefaultYes }
    $suffix = if ($DefaultYes) { '[Y/n]' } else { '[y/N]' }
    while ($true) {
        $answer = Read-Answer ("{0} {1} " -f $Question, $suffix)
        if ($null -eq $answer) { return $false }  # EOF is not permission
        $answer = $answer.ToLowerInvariant()
        if ($answer -eq '') { return $DefaultYes }
        if ($answer -eq 'y' -or $answer -eq 'yes') { return $true }
        if ($answer -eq 'n' -or $answer -eq 'no') { return $false }
        Write-Host 'Please answer y or n.' -ForegroundColor Yellow
    }
}

function Resolve-UserPath {
    param([string]$PathText)
    $p = $PathText.Trim()
    if ($p.Length -ge 2 -and $p.StartsWith('"') -and $p.EndsWith('"')) {
        $p = $p.Substring(1, $p.Length - 2).Trim()
    }
    if ($p -eq '~') {
        $p = $env:USERPROFILE
    } elseif ($p.StartsWith('~\') -or $p.StartsWith('~/')) {
        $p = Join-Path $env:USERPROFILE $p.Substring(2)
    }
    $p = [Environment]::ExpandEnvironmentVariables($p)
    $full = [IO.Path]::GetFullPath($p)
    if ($full.Length -gt 3 -and $full.EndsWith('\')) { $full = $full.TrimEnd('\') }
    return $full
}

function Get-InstallMarker {
    param([string]$Folder)
    $markerPath = Join-Path $Folder $MarkerName
    if (-not (Test-Path -LiteralPath $markerPath -PathType Leaf)) { return $null }
    try {
        $raw = [IO.File]::ReadAllText($markerPath, [Text.Encoding]::UTF8)
        $data = $raw | ConvertFrom-Json
        if ($data -and $data.product -eq 'Finder') { return $data }
    } catch { }
    return $null
}

function Get-FolderState {
    param([string]$Folder)
    if (-not (Test-Path -LiteralPath $Folder)) { return 'missing' }
    if (-not (Test-Path -LiteralPath $Folder -PathType Container)) { return 'file' }
    $items = @(Get-ChildItem -LiteralPath $Folder -Force -ErrorAction SilentlyContinue)
    if ($items.Count -eq 0) { return 'empty' }
    if (Get-InstallMarker -Folder $Folder) { return 'finder' }
    return 'nonempty'
}

function Refresh-ProcessPath {
    $parts = New-Object System.Collections.Generic.List[string]
    $seen = @{}
    $sources = @(
        [Environment]::GetEnvironmentVariable('Path', 'Machine'),
        [Environment]::GetEnvironmentVariable('Path', 'User'),
        $env:Path
    )
    foreach ($source in $sources) {
        if (-not $source) { continue }
        foreach ($part in ($source -split ';')) {
            $trimmed = [Environment]::ExpandEnvironmentVariables($part.Trim())
            if (-not $trimmed) { continue }
            $key = $trimmed.TrimEnd('\').ToLowerInvariant()
            if ($seen.ContainsKey($key)) { continue }
            $seen[$key] = $true
            [void]$parts.Add($trimmed)
        }
    }
    $env:Path = ($parts -join ';')
}

function Get-FossilCandidate {
    param([string]$ExePath)
    if (-not $ExePath) { return $null }
    try {
        if (-not (Test-Path -LiteralPath $ExePath -PathType Leaf)) { return $null }
        $output = @(& $ExePath version 2>&1)
        $code = $LASTEXITCODE
        if ($null -ne $code -and $code -ne 0) { return $null }
        $text = ($output | ForEach-Object { [string]$_ }) -join "`n"
        $match = [regex]::Match($text, '(?i)\bversion\s+(\d+)\.(\d+)(?:\.(\d+))?')
        if (-not $match.Success) { return $null }
        $major = [int]$match.Groups[1].Value
        $minor = [int]$match.Groups[2].Value
        $patch = 0
        if ($match.Groups[3].Success -and $match.Groups[3].Value) { $patch = [int]$match.Groups[3].Value }
        $version = New-Object System.Version($major, $minor, $patch)
        return [pscustomobject]@{
            Path = [IO.Path]::GetFullPath($ExePath)
            Version = $version
            VersionText = ('{0}.{1}' -f $major, $minor)
            Supported = ($version -ge $MinimumFossilVersion)
            RawVersion = $text.Trim()
        }
    } catch {
        return $null
    }
}

function Find-Fossil {
    param([string]$ExplicitPath = '')
    if ($ExplicitPath) {
        $full = [IO.Path]::GetFullPath($ExplicitPath)
        $info = Get-FossilCandidate -ExePath $full
        if (-not $info) { throw ("Fossil could not be run at the specified path: {0}" -f $full) }
        if (-not $info.Supported) {
            throw ("Fossil at {0} is version {1}, but Finder requires {2}+. Omit -FossilPath to let the installer find or install a supported Fossil." -f $full, $info.VersionText, $MinimumFossilVersion)
        }
        return $info
    }

    $candidates = New-Object System.Collections.Generic.List[string]
    if ($env:FINDER_FOSSIL) { [void]$candidates.Add($env:FINDER_FOSSIL) }
    foreach ($name in @('fossil', 'fossil.exe')) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd -and $cmd.Source) { [void]$candidates.Add($cmd.Source) }
    }
    if ($env:LOCALAPPDATA) {
        [void]$candidates.Add((Join-Path $env:LOCALAPPDATA 'Programs\Fossil\fossil.exe'))
        [void]$candidates.Add((Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Links\fossil.exe'))
    }
    if ($env:ProgramFiles) { [void]$candidates.Add((Join-Path $env:ProgramFiles 'Fossil\fossil.exe')) }
    if (${env:ProgramFiles(x86)}) { [void]$candidates.Add((Join-Path ${env:ProgramFiles(x86)} 'Fossil\fossil.exe')) }

    $seen = @{}
    $oldest = $null
    foreach ($candidate in $candidates) {
        if (-not $candidate) { continue }
        $key = $candidate.ToLowerInvariant()
        if ($seen.ContainsKey($key)) { continue }
        $seen[$key] = $true
        $info = Get-FossilCandidate -ExePath $candidate
        if (-not $info) { continue }
        if ($info.Supported) { return $info }
        if (-not $oldest) { $oldest = $info }
    }
    return $oldest
}

function Install-Fossil {
    Write-Host ''
    $winget = Get-Command winget -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($winget -and $winget.Source) {
        Write-Host 'Installing Fossil with winget (Fossil.Fossil)...'
        try {
            & $winget.Source install --id Fossil.Fossil -e --source winget --accept-package-agreements --accept-source-agreements
            $wingetCode = $LASTEXITCODE
        } catch {
            $wingetCode = 1
            Write-Host ("winget failed: {0}" -f $_.Exception.Message) -ForegroundColor Yellow
        }
        Refresh-ProcessPath
        $installed = Find-Fossil
        if ($installed -and $installed.Supported) { return $installed }
        Write-Host ("winget could not provide a usable Fossil (exit code {0}); trying the official download instead." -f $wingetCode) -ForegroundColor Yellow
    } else {
        Write-Host 'winget was not found; using the verified official Fossil download.'
    }

    Write-Host ("Downloading Fossil {0} from {1}" -f $FossilFallbackVersion, $FossilFallbackUrl)
    $tempRoot = Join-Path ([IO.Path]::GetTempPath()) ('finder-fossil-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
    try {
        $zipPath = Join-Path $tempRoot 'fossil.zip'
        Invoke-WebRequest -Uri $FossilFallbackUrl -OutFile $zipPath -UseBasicParsing -Headers @{ 'User-Agent' = 'Finder-Installer' } -TimeoutSec 300
        $actualHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $zipPath).Hash.ToLowerInvariant()
        if ($actualHash -ne $FossilFallbackSha256) {
            throw ("Fossil download checksum mismatch (expected {0}, got {1})." -f $FossilFallbackSha256, $actualHash)
        }
        $extractDir = Join-Path $tempRoot 'extract'
        Expand-Archive -LiteralPath $zipPath -DestinationPath $extractDir -Force
        $exe = Get-ChildItem -LiteralPath $extractDir -Recurse -File -Filter 'fossil.exe' -ErrorAction SilentlyContinue | Select-Object -First 1
        if (-not $exe) { throw 'Fossil download did not contain fossil.exe.' }
        $targetDir = Join-Path $env:LOCALAPPDATA 'Programs\Fossil'
        New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
        $targetExe = Join-Path $targetDir 'fossil.exe'
        Copy-Item -LiteralPath $exe.FullName -Destination $targetExe -Force
        $info = Get-FossilCandidate -ExePath $targetExe
        if (-not $info -or -not $info.Supported) {
            throw ("Installed Fossil at {0} did not report a supported version ({1}+)." -f $targetExe, $MinimumFossilVersion)
        }
        return $info
    } finally {
        if (Test-Path -LiteralPath $tempRoot) {
            Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

function Get-PythonCandidate {
    param([string]$Exe, [string[]]$Prefix = @())
    if (-not $Exe) { return $null }
    try {
        if (-not (Test-Path -LiteralPath $Exe -PathType Leaf)) { return $null }
        $probeCode = 'import sys, argparse, json, hashlib, zipfile, tarfile; print(sys.executable); print(sys.version_info[0], sys.version_info[1], sys.version_info[2])'
        $argList = @()
        if ($Prefix -and $Prefix.Count -gt 0) { $argList += $Prefix }
        $argList += @('-c', $probeCode)
        $output = @(& $Exe @argList 2>$null)
        $code = $LASTEXITCODE
        if ($null -ne $code -and $code -ne 0) { return $null }
        $lines = @($output | ForEach-Object { ([string]$_).Trim() } | Where-Object { $_ -ne '' })
        if ($lines.Count -lt 2) { return $null }
        $reportedExe = $lines[0]
        $versionText = $lines[1]
        if (-not (Test-Path -LiteralPath $reportedExe -PathType Leaf)) { return $null }
        $match = [regex]::Match($versionText, '^(\d+)\s+(\d+)\s+(\d+)$')
        if (-not $match.Success) { return $null }
        $version = New-Object System.Version([int]$match.Groups[1].Value, [int]$match.Groups[2].Value, [int]$match.Groups[3].Value)
        return [pscustomobject]@{
            Path = [IO.Path]::GetFullPath($reportedExe)
            Version = $version
            VersionText = ('{0}.{1}.{2}' -f $match.Groups[1].Value, $match.Groups[2].Value, $match.Groups[3].Value)
            Supported = ($version -ge $MinimumPythonVersion)
            RawVersion = $versionText
        }
    } catch {
        return $null
    }
}

function Find-Python {
    param([string]$ExplicitPath = '')
    if ($ExplicitPath) {
        $p = $ExplicitPath.Trim().Trim('"')
        if ($p -eq '~') { $p = $env:USERPROFILE }
        elseif ($p.StartsWith('~\') -or $p.StartsWith('~/')) { $p = Join-Path $env:USERPROFILE $p.Substring(2) }
        $full = [IO.Path]::GetFullPath([Environment]::ExpandEnvironmentVariables($p))
        $info = Get-PythonCandidate -Exe $full
        if (-not $info) { throw ("Python could not be run at the specified path: {0}" -f $full) }
        if (-not $info.Supported) {
            throw ("Python at {0} is version {1}, but Finder requires {2}+. Omit -PythonPath to let the installer find or install a supported Python." -f $full, $info.VersionText, $MinimumPythonVersion)
        }
        return $info
    }

    $candidates = New-Object System.Collections.Generic.List[object]
    if ($env:FINDER_PYTHON) {
        [void]$candidates.Add([pscustomobject]@{ Exe = $env:FINDER_PYTHON; Prefix = @() })
    }
    foreach ($name in @('py', 'py.exe')) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd -and $cmd.Source) { [void]$candidates.Add([pscustomobject]@{ Exe = $cmd.Source; Prefix = @('-3') }) }
    }
    foreach ($cmd in @(Get-Command 'python3*' -ErrorAction SilentlyContinue)) {
        if ($cmd -and $cmd.Source -and $cmd.Source -notmatch '\.py$') {
            [void]$candidates.Add([pscustomobject]@{ Exe = $cmd.Source; Prefix = @() })
        }
    }
    foreach ($name in @('python', 'python3')) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd -and $cmd.Source) { [void]$candidates.Add([pscustomobject]@{ Exe = $cmd.Source; Prefix = @() }) }
    }

    $roots = New-Object System.Collections.Generic.List[string]
    if ($env:LOCALAPPDATA) {
        [void]$roots.Add((Join-Path $env:LOCALAPPDATA 'Programs\Python'))
        [void]$roots.Add((Join-Path $env:LOCALAPPDATA 'Python'))
    }
    if ($env:ProgramFiles) { [void]$roots.Add($env:ProgramFiles) }
    if (${env:ProgramFiles(x86)}) { [void]$roots.Add(${env:ProgramFiles(x86)}) }
    foreach ($root in $roots) {
        if (-not (Test-Path -LiteralPath $root -PathType Container)) { continue }
        foreach ($dir in @(Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue | Sort-Object Name -Descending)) {
            if ($root -eq $env:ProgramFiles -or $root -eq ${env:ProgramFiles(x86)}) {
                if ($dir.Name -notlike 'Python3*') { continue }
            }
            $exe = Join-Path $dir.FullName 'python.exe'
            if (Test-Path -LiteralPath $exe -PathType Leaf) {
                [void]$candidates.Add([pscustomobject]@{ Exe = $exe; Prefix = @() })
            }
        }
    }

    $seen = @{}
    $oldest = $null
    foreach ($candidate in $candidates) {
        if (-not $candidate.Exe) { continue }
        $key = ($candidate.Exe + '|' + (@($candidate.Prefix) -join ' ')).ToLowerInvariant()
        if ($seen.ContainsKey($key)) { continue }
        $seen[$key] = $true
        $info = Get-PythonCandidate -Exe $candidate.Exe -Prefix @($candidate.Prefix)
        if (-not $info) { continue }
        if ($info.Supported) { return $info }
        if (-not $oldest) { $oldest = $info }
    }
    return $oldest
}

function Install-Python {
    Write-Host ''
    $winget = Get-Command winget -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($winget -and $winget.Source) {
        Write-Host 'Installing Python with winget (Python.Python.3.12)...'
        try {
            & $winget.Source install --id Python.Python.3.12 -e --source winget --accept-package-agreements --accept-source-agreements
            $wingetCode = $LASTEXITCODE
        } catch {
            $wingetCode = 1
            Write-Host ("winget failed: {0}" -f $_.Exception.Message) -ForegroundColor Yellow
        }
        Refresh-ProcessPath
        $installed = Find-Python
        if ($installed -and $installed.Supported) { return $installed }
        Write-Host ("winget could not provide a usable Python (exit code {0}); trying the official installer instead." -f $wingetCode) -ForegroundColor Yellow
    } else {
        Write-Host 'winget was not found; using the verified official Python installer.'
    }

    $arch = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
    if ($arch -ne 'AMD64') {
        throw ("Automatic Python fallback download is only configured for x64 Windows (detected {0}). Install Python {1}+ from https://www.python.org/downloads/windows/ or with winget." -f $arch, $MinimumPythonVersion)
    }

    Write-Host ("Downloading Python {0} (64-bit) from {1}" -f $PythonFallbackVersion, $PythonFallbackUrl)
    $tempRoot = Join-Path ([IO.Path]::GetTempPath()) ('finder-python-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
    try {
        $installerPath = Join-Path $tempRoot 'python-setup.exe'
        Invoke-WebRequest -Uri $PythonFallbackUrl -OutFile $installerPath -UseBasicParsing -Headers @{ 'User-Agent' = 'Finder-Installer' } -TimeoutSec 300
        $actualHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $installerPath).Hash.ToLowerInvariant()
        if ($actualHash -ne $PythonFallbackSha256) {
            throw ("Python download checksum mismatch (expected {0}, got {1})." -f $PythonFallbackSha256, $actualHash)
        }
        Write-Host 'Running the official Python installer for the current user (silent)...'
        $process = Start-Process -FilePath $installerPath -ArgumentList @('/quiet', 'InstallAllUsers=0', 'PrependPath=1', 'Include_launcher=1', 'Include_pip=1', 'Include_test=0') -Wait -PassThru
        if ($process.ExitCode -ne 0) {
            throw ("Python installer exited with code {0}." -f $process.ExitCode)
        }
        Refresh-ProcessPath
        $installed = Find-Python
        if ($installed -and $installed.Supported) { return $installed }
        throw ("Python installer completed, but Python {0}+ could not be found afterward." -f $MinimumPythonVersion)
    } finally {
        if (Test-Path -LiteralPath $tempRoot) {
            Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

function Get-OptionalListerStatus {
    $result = [ordered]@{}
    foreach ($name in @('bsdtar', '7z', '7zz', 'unrar')) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd -and $cmd.Source) { $result[$name] = $cmd.Source } else { $result[$name] = $null }
    }
    return $result
}

function Find-ExistingInstall {
    $candidates = New-Object System.Collections.Generic.List[string]
    try {
        $reg = Get-ItemProperty -Path $RegistryKey -Name InstallDir -ErrorAction Stop
        if ($reg -and $reg.InstallDir) { [void]$candidates.Add([string]$reg.InstallDir) }
    } catch { }
    if ($env:LOCALAPPDATA) {
        [void]$candidates.Add((Join-Path $env:LOCALAPPDATA 'Programs\Finder'))
        $programsDir = Join-Path $env:LOCALAPPDATA 'Programs'
        if (Test-Path -LiteralPath $programsDir -PathType Container) {
            foreach ($dir in @(Get-ChildItem -LiteralPath $programsDir -Directory -ErrorAction SilentlyContinue)) {
                [void]$candidates.Add($dir.FullName)
            }
        }
    }
    foreach ($name in @('finder.cmd', 'finder.exe', 'finder')) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd -and $cmd.Source) {
            $dir = Split-Path -Parent $cmd.Source
            if ($dir) { [void]$candidates.Add($dir) }
        }
    }

    $seen = @{}
    foreach ($dir in $candidates) {
        if (-not $dir) { continue }
        try { $full = [IO.Path]::GetFullPath($dir) } catch { continue }
        $key = $full.TrimEnd('\').ToLowerInvariant()
        if ($seen.ContainsKey($key)) { continue }
        $seen[$key] = $true
        if (-not (Test-Path -LiteralPath $full -PathType Container)) { continue }
        $marker = Get-InstallMarker -Folder $full
        if ($marker) {
            return [pscustomobject]@{ Path = $full; Marker = $marker }
        }
    }
    return $null
}

function Get-TargetPath {
    param([string]$BaseDir, [string]$RelativePath)
    $parts = @($RelativePath -split '/')
    foreach ($part in $parts) {
        if (-not $part -or $part -eq '.' -or $part -eq '..') {
            throw ("Unsafe relative path in install data: {0}" -f $RelativePath)
        }
    }
    $nativeRel = ($parts -join [IO.Path]::DirectorySeparatorChar)
    $baseFull = [IO.Path]::GetFullPath($BaseDir).TrimEnd('\') + '\'
    $target = [IO.Path]::GetFullPath((Join-Path $BaseDir $nativeRel))
    if (-not $target.StartsWith($baseFull, [StringComparison]::OrdinalIgnoreCase)) {
        throw ("Install path escapes destination folder: {0}" -f $RelativePath)
    }
    return $target
}

function Expand-GitHubArchive {
    param([string]$ArchivePath, [string]$StagingDir)
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $stagingFull = [IO.Path]::GetFullPath($StagingDir).TrimEnd('\') + '\'
    $result = New-Object System.Collections.Generic.List[object]
    $rootName = $null
    $seen = @{}
    $zip = [IO.Compression.ZipFile]::OpenRead($ArchivePath)
    try {
        foreach ($entry in $zip.Entries) {
            $name = $entry.FullName.Replace('\', '/')
            if (-not $name) { continue }
            $isDir = $name.EndsWith('/')
            $trimmed = $name.TrimEnd('/')
            $parts = @($trimmed -split '/')
            if ($parts.Count -eq 0) { continue }
            foreach ($part in $parts) {
                if (-not $part -or $part -eq '.' -or $part -eq '..') {
                    throw ("Unsafe path in downloaded archive: {0}" -f $entry.FullName)
                }
            }
            if ($null -eq $rootName) { $rootName = $parts[0] }
            elseif ($parts[0] -cne $rootName) {
                throw ("Unexpected top-level layout in downloaded archive: {0}" -f $entry.FullName)
            }
            if ($parts.Count -eq 1) {
                if (-not $isDir) { throw ("Unexpected file at archive root: {0}" -f $entry.FullName) }
                continue
            }
            if ($isDir) { continue }
            $relParts = @($parts[1..($parts.Count - 1)])
            $rel = ($relParts -join '/')
            $key = $rel.ToLowerInvariant()
            if ($seen.ContainsKey($key)) { throw ("Duplicate path in downloaded archive: {0}" -f $rel) }
            $seen[$key] = $true
            $target = [IO.Path]::GetFullPath((Join-Path $StagingDir ($relParts -join [IO.Path]::DirectorySeparatorChar)))
            if (-not $target.StartsWith($stagingFull, [StringComparison]::OrdinalIgnoreCase)) {
                throw ("Unsafe path in downloaded archive: {0}" -f $entry.FullName)
            }
            $parent = [IO.Path]::GetDirectoryName($target)
            if ($parent) { [IO.Directory]::CreateDirectory($parent) | Out-Null }
            $inStream = $entry.Open()
            try {
                $outStream = [IO.File]::Create($target)
                try { $inStream.CopyTo($outStream) } finally { $outStream.Dispose() }
            } finally {
                $inStream.Dispose()
            }
            [void]$result.Add([pscustomobject]@{ Rel = $rel; SourcePath = $target })
        }
    } finally {
        $zip.Dispose()
    }
    if ($result.Count -eq 0) { throw 'The downloaded archive contains no files.' }
    return $result
}

function Install-Files {
    param(
        [string]$Destination,
        [object[]]$ExtractedFiles,
        [object]$OldMarker,
        [string]$Repo,
        [string]$Branch,
        [string]$SourceUrl,
        [string]$SourceSha256,
        [object]$PythonInfo,
        [object]$FossilInfo,
        [object]$OptionalListers,
        [string]$TempRoot
    )

    $markerPath = Join-Path $Destination $MarkerName
    $newFiles = @($ExtractedFiles | Where-Object { $_.Rel.ToLowerInvariant() -ne $MarkerName })
    if ($newFiles.Count -eq 0) { throw 'The downloaded archive contains no installable files.' }

    $oldFiles = @()
    if ($OldMarker -and $OldMarker.files) { $oldFiles = @($OldMarker.files | ForEach-Object { [string]$_ }) }
    $oldSet = @{}
    foreach ($oldRel in $oldFiles) {
        $oldSet[$oldRel.ToLowerInvariant()] = $true
    }
    $newSet = @{}
    foreach ($file in $newFiles) {
        $key = $file.Rel.ToLowerInvariant()
        if ($newSet.ContainsKey($key)) { throw ("Duplicate file name in archive: {0}" -f $file.Rel) }
        $newSet[$key] = $true
    }

    # Refuse to overwrite files we do not manage.
    foreach ($file in $newFiles) {
        $target = Get-TargetPath -BaseDir $Destination -RelativePath $file.Rel
        if (Test-Path -LiteralPath $target) {
            if (Test-Path -LiteralPath $target -PathType Container) {
                throw ("Cannot install file over an existing folder: {0}" -f $target)
            }
            if (-not $oldSet.ContainsKey($file.Rel.ToLowerInvariant())) {
                throw ("Refusing to overwrite an unrelated file: {0}. Move it away or choose another folder." -f $target)
            }
        }
    }

    $backupRoot = Join-Path $TempRoot 'backup'
    New-Item -ItemType Directory -Path $backupRoot -Force | Out-Null
    $oldMarkerBytes = $null
    if (Test-Path -LiteralPath $markerPath -PathType Leaf) {
        $oldMarkerBytes = [IO.File]::ReadAllBytes($markerPath)
        [IO.File]::WriteAllBytes((Join-Path $backupRoot $MarkerName), $oldMarkerBytes)
    }
    foreach ($oldRel in $oldFiles) {
        if ($oldRel.ToLowerInvariant() -eq $MarkerName) { continue }
        $oldTarget = Get-TargetPath -BaseDir $Destination -RelativePath $oldRel
        if (Test-Path -LiteralPath $oldTarget -PathType Leaf) {
            $backupTarget = Join-Path $backupRoot (($oldRel -split '/') -join [IO.Path]::DirectorySeparatorChar)
            $backupParent = [IO.Path]::GetDirectoryName($backupTarget)
            if ($backupParent) { [IO.Directory]::CreateDirectory($backupParent) | Out-Null }
            [IO.File]::Copy($oldTarget, $backupTarget, $true)
        }
    }
    $copied = New-Object System.Collections.Generic.List[object]
    $tmpMarker = $null
    try {
        foreach ($file in $newFiles) {
            $target = Get-TargetPath -BaseDir $Destination -RelativePath $file.Rel
            $parent = [IO.Path]::GetDirectoryName($target)
            if ($parent) { [IO.Directory]::CreateDirectory($parent) | Out-Null }
            [IO.File]::Copy($file.SourcePath, $target, $true)
            [void]$copied.Add([pscustomobject]@{ Rel = $file.Rel; Target = $target })
        }
        foreach ($oldRel in $oldFiles) {
            if ($oldRel.ToLowerInvariant() -eq $MarkerName) { continue }
            if ($newSet.ContainsKey($oldRel.ToLowerInvariant())) { continue }
            $oldTarget = Get-TargetPath -BaseDir $Destination -RelativePath $oldRel
            if (Test-Path -LiteralPath $oldTarget -PathType Leaf) {
                Remove-Item -LiteralPath $oldTarget -Force
            }
        }

        $now = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
        $installedAt = $now
        if ($OldMarker -and $OldMarker.installed_at) { $installedAt = [string]$OldMarker.installed_at }
        $fileList = @($newFiles | ForEach-Object { $_.Rel } | Sort-Object)
        $markerData = [ordered]@{
            schema = 1
            product = 'Finder'
            repo = $Repo
            branch = $Branch
            source_url = $SourceUrl
            source_sha256 = $SourceSha256
            installed_at = $installedAt
            updated_at = $now
            python_path = $PythonInfo.Path
            python_version = $PythonInfo.VersionText
            fossil_path = $FossilInfo.Path
            fossil_version = $FossilInfo.VersionText
            optional_listers = $OptionalListers
            files = $fileList
        }
        $markerJson = $markerData | ConvertTo-Json -Depth 6
        $tmpMarker = Join-Path $Destination ('.install.json.' + [Guid]::NewGuid().ToString('N') + '.tmp')
        [IO.File]::WriteAllText($tmpMarker, $markerJson, (New-Object Text.UTF8Encoding($false)))
        if (Test-Path -LiteralPath $markerPath -PathType Leaf) {
            [IO.File]::Replace($tmpMarker, $markerPath, [NullString]::Value)
        } else {
            [IO.File]::Move($tmpMarker, $markerPath)
        }
    } catch {
        # Roll back managed files and marker to the previous state.
        if ($tmpMarker -and (Test-Path -LiteralPath $tmpMarker)) {
            Remove-Item -LiteralPath $tmpMarker -Force -ErrorAction SilentlyContinue
        }
        foreach ($entry in $copied) {
            if (Test-Path -LiteralPath $entry.Target -PathType Leaf) {
                Remove-Item -LiteralPath $entry.Target -Force -ErrorAction SilentlyContinue
            }
        }
        foreach ($oldRel in $oldFiles) {
            if ($oldRel.ToLowerInvariant() -eq $MarkerName) { continue }
            $backupTarget = Join-Path $backupRoot (($oldRel -split '/') -join [IO.Path]::DirectorySeparatorChar)
            if (Test-Path -LiteralPath $backupTarget -PathType Leaf) {
                $oldTarget = Get-TargetPath -BaseDir $Destination -RelativePath $oldRel
                $parent = [IO.Path]::GetDirectoryName($oldTarget)
                if ($parent) { [IO.Directory]::CreateDirectory($parent) | Out-Null }
                [IO.File]::Copy($backupTarget, $oldTarget, $true)
            }
        }
        if ($null -ne $oldMarkerBytes) {
            [IO.File]::WriteAllBytes($markerPath, $oldMarkerBytes)
        } elseif (Test-Path -LiteralPath $markerPath -PathType Leaf) {
            Remove-Item -LiteralPath $markerPath -Force -ErrorAction SilentlyContinue
        }
        throw
    }
}

# ---------------------------------------------------------------------------
# Banner
# ---------------------------------------------------------------------------
Write-Host ''
Write-Host '=== Finder installer ===' -ForegroundColor Cyan
Write-Host ("Platform : Windows / PowerShell {0}" -f $PSVersionTable.PSVersion)
Write-Host ("Source   : {0} (branch {1})" -f $Repo, $Branch)
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
} catch { }

# ---------------------------------------------------------------------------
# 1. Prerequisite checks (extensible list)
#    Add future required tools/runtimes to $requirements below: each entry
#    supplies a Find probe, an Install action, a minimum version and a manual
#    fallback URL. Every requirement is checked and reported before install.
# ---------------------------------------------------------------------------
$requirements = @(
    [pscustomobject]@{
        Id = 'python'
        Name = 'Python'
        Minimum = '3.9'
        Find = { param($explicit) Find-Python -ExplicitPath $explicit }
        Install = { Install-Python }
        Explicit = $PythonPath
        Description = 'Python 3.9+ is required by Finder. It can be installed with winget or the official python.org installer.'
        ManualUrl = 'https://www.python.org/downloads/windows/'
    },
    [pscustomobject]@{
        Id = 'fossil'
        Name = 'Fossil'
        Minimum = '2.26'
        Find = { param($explicit) Find-Fossil -ExplicitPath $explicit }
        Install = { Install-Fossil }
        Explicit = $FossilPath
        Description = 'Fossil 2.26+ is required by Finder. It can be installed with winget or the official Fossil download.'
        ManualUrl = 'https://fossil-scm.org/home/uv/download.html'
    }
)
$resolved = @{}
Write-Host 'Checking prerequisites...'
foreach ($req in $requirements) {
    try {
        $found = & $req.Find $req.Explicit
    } catch {
        Write-Host ("ERROR: {0}" -f $_.Exception.Message) -ForegroundColor Red
        exit 1
    }
    if ($found -and $found.Supported) {
        $resolved[$req.Id] = $found
        Write-Host ("{0,-8}: {1} ({2})" -f $req.Name, $found.VersionText, $found.Path) -ForegroundColor Green
        continue
    }
    if ($found) {
        Write-Host ("{0} {1} was found at {2}, but Finder requires {3}+." -f $req.Name, $found.VersionText, $found.Path, $req.Minimum) -ForegroundColor Yellow
        $question = ("Install/upgrade {0} to {1}+ now?" -f $req.Name, $req.Minimum)
    } else {
        Write-Host ("{0} is not installed." -f $req.Name) -ForegroundColor Yellow
        $question = ("Install {0} now?" -f $req.Name)
    }
    Write-Host $req.Description
    if (-not (Ask-YesNo -Question $question -DefaultYes $true)) {
        Write-Host ("{0} is required; nothing was installed." -f $req.Name) -ForegroundColor Yellow
        Write-Host ("Install {0} manually from {1} and re-run this installer." -f $req.Name, $req.ManualUrl) -ForegroundColor Yellow
        exit 1
    }
    try {
        $found = & $req.Install
    } catch {
        Write-Host ("ERROR: {0} installation failed: {1}" -f $req.Name, $_.Exception.Message) -ForegroundColor Red
        Write-Host ("Install {0} manually from {1} and re-run this installer." -f $req.Name, $req.ManualUrl) -ForegroundColor Yellow
        exit 1
    }
    if (-not $found -or -not $found.Supported) {
        Write-Host ("ERROR: {0} installation did not provide a supported version ({1}+)." -f $req.Name, $req.Minimum) -ForegroundColor Red
        Write-Host ("Install {0} manually from {1} and re-run this installer." -f $req.Name, $req.ManualUrl) -ForegroundColor Yellow
        exit 1
    }
    $resolved[$req.Id] = $found
    Write-Host ("{0,-8}: {1} ({2})" -f $req.Name, $found.VersionText, $found.Path) -ForegroundColor Green
}
$python = $resolved['python']
$fossil = $resolved['fossil']
$optionalListers = Get-OptionalListerStatus
$listerParts = @()
foreach ($listerName in @('bsdtar', '7z', '7zz', 'unrar')) {
    if ($optionalListers[$listerName]) { $listerParts += ("{0}=yes" -f $listerName) } else { $listerParts += ("{0}=no" -f $listerName) }
}
Write-Host ("Optional : {0} (archive listers are not required)" -f ($listerParts -join ', '))

# ---------------------------------------------------------------------------
# 2. Locate existing Finder install, or ask for a folder to create
# ---------------------------------------------------------------------------
$explicitDir = $null
if ($InstallDir) {
    $explicitDir = Resolve-UserPath -PathText $InstallDir
}

$existing = $null
if ($explicitDir) {
    $state = Get-FolderState -Folder $explicitDir
    if ($state -eq 'file') { Write-Host ("ERROR: install path is a file, not a folder: {0}" -f $explicitDir) -ForegroundColor Red; exit 1 }
    if ($state -eq 'finder') {
        $existing = [pscustomobject]@{ Path = $explicitDir; Marker = (Get-InstallMarker -Folder $explicitDir) }
    } elseif ($state -eq 'nonempty') {
        Write-Host ("ERROR: folder is not empty and is not a Finder installation: {0}" -f $explicitDir) -ForegroundColor Red
        Write-Host 'Choose a new/empty folder, or remove/move the unrelated files first.' -ForegroundColor Yellow
        exit 1
    }
} else {
    $existing = Find-ExistingInstall
}

$targetDir = $null
$oldMarker = $null
$createdDir = $false
if ($existing) {
    $targetDir = $existing.Path
    $oldMarker = $existing.Marker
    Write-Host ("Found existing Finder installation: {0}" -f $targetDir) -ForegroundColor Green
} else {
    $defaultDir = if ($env:LOCALAPPDATA) { Join-Path $env:LOCALAPPDATA 'Programs\Finder' } else { Join-Path $env:USERPROFILE 'Finder' }
    if ($explicitDir) {
        $targetDir = $explicitDir
        Write-Host ("Finder is not installed there yet; creating: {0}" -f $targetDir)
    } else {
        Write-Host 'Finder is not installed yet.'
        while ($true) {
            $answer = Read-Answer ("Folder to create/install Finder into [{0}]: " -f $defaultDir)
            if ($null -eq $answer) {
                Write-Host ''
                Write-Host 'ERROR: No install folder was provided.' -ForegroundColor Red
                exit 1
            }
            if ($answer -eq '') { $candidate = $defaultDir } else { $candidate = $answer }
            try { $candidate = Resolve-UserPath -PathText $candidate } catch {
                Write-Host ("Invalid folder path: {0}" -f $answer) -ForegroundColor Yellow
                continue
            }
            $state = Get-FolderState -Folder $candidate
            if ($state -eq 'file') {
                Write-Host ("That path is a file, not a folder: {0}" -f $candidate) -ForegroundColor Yellow
                continue
            }
            if ($state -eq 'nonempty') {
                Write-Host ("That folder is not empty and is not a Finder installation: {0}" -f $candidate) -ForegroundColor Yellow
                Write-Host 'Choose a new or empty folder.' -ForegroundColor Yellow
                continue
            }
            $targetDir = $candidate
            break
        }
    }
    if (-not (Test-Path -LiteralPath $targetDir)) {
        New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
        $createdDir = $true
    }
}

$originalLocation = (Get-Location).Path
Set-Location -LiteralPath $targetDir
Write-Host ("Install folder: {0}" -f $targetDir)

# ---------------------------------------------------------------------------
# 3. Download the GitHub branch archive, then install/update files
# ---------------------------------------------------------------------------
$tempRoot = Join-Path ([IO.Path]::GetTempPath()) ('finder-install-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
$exitCode = 0
try {
    $archivePath = Join-Path $tempRoot 'finder.zip'
    $url = $Repo.TrimEnd('/') + '/archive/refs/heads/' + $Branch + '.zip'
    Write-Host ("Downloading {0}" -f $url)
    Invoke-WebRequest -Uri $url -OutFile $archivePath -UseBasicParsing -Headers @{ 'User-Agent' = 'Finder-Installer' } -TimeoutSec 300
    if (-not (Test-Path -LiteralPath $archivePath -PathType Leaf) -or (Get-Item -LiteralPath $archivePath).Length -eq 0) {
        throw 'Download failed or produced an empty file.'
    }
    $archiveHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $archivePath).Hash.ToLowerInvariant()
    $extractRoot = Join-Path $tempRoot 'extract'
    New-Item -ItemType Directory -Path $extractRoot -Force | Out-Null
    $extracted = @(Expand-GitHubArchive -ArchivePath $archivePath -StagingDir $extractRoot)

    Install-Files -Destination $targetDir -ExtractedFiles $extracted -OldMarker $oldMarker `
        -Repo $Repo -Branch $Branch -SourceUrl $url -SourceSha256 $archiveHash `
        -PythonInfo $python -FossilInfo $fossil -OptionalListers $optionalListers -TempRoot $tempRoot

    try {
        if (-not (Test-Path -LiteralPath $RegistryKey)) { New-Item -Path $RegistryKey -Force | Out-Null }
        Set-ItemProperty -Path $RegistryKey -Name InstallDir -Value $targetDir
        Set-ItemProperty -Path $RegistryKey -Name Branch -Value $Branch
        Set-ItemProperty -Path $RegistryKey -Name PythonPath -Value $python.Path
        Set-ItemProperty -Path $RegistryKey -Name FossilPath -Value $fossil.Path
    } catch {
        Write-Host ("Warning: could not record the install folder in {0}: {1}" -f $RegistryKey, $_.Exception.Message) -ForegroundColor Yellow
        Write-Host ("Use -InstallDir `"{0}`" on future runs if the installer cannot find it automatically." -f $targetDir) -ForegroundColor Yellow
    }

    $installedCount = @($extracted | Where-Object { $_.Rel.ToLowerInvariant() -ne $MarkerName }).Count
    Write-Host ''
    if ($existing) {
        Write-Host ("Updated Finder in: {0}" -f $targetDir) -ForegroundColor Green
    } else {
        Write-Host ("Installed Finder into: {0}" -f $targetDir) -ForegroundColor Green
    }
    Write-Host ("Files installed        : {0}" -f $installedCount)
    Write-Host ("Python                 : {0} ({1})" -f $python.VersionText, $python.Path)
    Write-Host ("Fossil                 : {0} ({1})" -f $fossil.VersionText, $fossil.Path)
    Write-Host ("Optional archive tools : {0}" -f ($listerParts -join ', '))
    if (-not (Test-Path -LiteralPath (Join-Path $targetDir 'finder.py') -PathType Leaf)) {
        Write-Host 'Note: finder.py was not present in the downloaded branch yet; only the files currently on GitHub were installed.' -ForegroundColor Yellow
    }
    Write-Host ''
    Write-Host 'Next steps:'
    Write-Host ("  cd `"{0}`"" -f $targetDir)
    Write-Host '  Read README.md'
} catch {
    Write-Host ("ERROR: {0}" -f $_.Exception.Message) -ForegroundColor Red
    $exitCode = 1
    if ($createdDir -and (Test-Path -LiteralPath $targetDir)) {
        Set-Location -LiteralPath $originalLocation
        Remove-Item -LiteralPath $targetDir -Recurse -Force -ErrorAction SilentlyContinue
    }
} finally {
    if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}
exit $exitCode
