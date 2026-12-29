#Requires -Version 5.1
<#
.SYNOPSIS
    Download and install (or update) the ai-tester branch of Dirts-AI on Windows.

.DESCRIPTION
    Checks for the dependencies ai-tester needs (Python 3.7+ and Ollama),
    asks permission before installing any missing dependency, downloads the
    ai-tester branch snapshot from GitHub, and copies it into the chosen
    folder. No administrator rights are required except when a dependency
    installer (winget) asks for them.

.PARAMETER InstallDir
    Destination folder. Defaults to asking for %USERPROFILE%\ai-tester.

.PARAMETER Repo
    GitHub repository URL (default https://github.com/dirt2901/Dirts-AI).

.PARAMETER Branch
    Branch to install (default ai-tester).

.PARAMETER Help
    Show usage and exit.

.EXAMPLE
    .\install.ps1
    .\install.ps1 -InstallDir C:\Tools\ai-tester
#>
[CmdletBinding()]
param(
    [string]$InstallDir = '',
    [string]$Repo = 'https://github.com/dirt2901/Dirts-AI',
    [string]$Branch = 'ai-tester',
    [switch]$Help
)

$ErrorActionPreference = 'Stop'

function Show-Usage {
    Write-Host @"
ai-tester installer (Windows PowerShell 5.1+)

Usage:
  .\install.ps1 [-InstallDir <folder>] [-Branch ai-tester] [-Repo <url>]

The installer checks Python 3.7+ and Ollama, asks permission before installing
any missing dependency with winget, asks before downloading the GitHub archive,
and asks before updating a non-empty folder. Same-name files are replaced;
other files in the folder are kept. Git is not required.
"@
}

if ($Help) { Show-Usage; exit 0 }

$ExtractScript = @'
import pathlib
import shutil
import sys
import zipfile

archive, destination = sys.argv[1], sys.argv[2]
dest = pathlib.Path(destination)
dest.mkdir(parents=True, exist_ok=True)
with zipfile.ZipFile(archive, "r") as zf:
    infos = zf.infolist()
    roots = set()
    for info in infos:
        pure = pathlib.PurePosixPath(info.filename)
        if pure.is_absolute() or ".." in pure.parts:
            raise SystemExit("unsafe archive path: %s" % info.filename)
        if pure.parts:
            roots.add(pure.parts[0])
    if len(roots) != 1:
        raise SystemExit("unexpected archive layout")
    root = next(iter(roots))
    files = {}
    for info in infos:
        if info.is_dir():
            continue
        pure = pathlib.PurePosixPath(info.filename)
        if len(pure.parts) < 2 or pure.parts[0] != root:
            raise SystemExit("unexpected archive path: %s" % info.filename)
        rel = pathlib.PurePosixPath(*pure.parts[1:])
        target = dest.joinpath(*rel.parts)
        target.parent.mkdir(parents=True, exist_ok=True)
        with zf.open(info, "r") as src, open(target, "wb") as out:
            shutil.copyfileobj(src, out)
        files[rel.as_posix()] = True
for required in ("ollama-bench.py", "enter-prompt-models-spreadsheet-safe.ps1",
                 "README.md", "README-PORTABLE.md", "TESTING-WORKFLOW.md"):
    if required not in files:
        raise SystemExit("downloaded archive is missing required file: %s" % required)
print("Installed %d files" % len(files))
'@

function Read-Answer {
    param([string]$Prompt)
    Write-Host -NoNewline $Prompt
    try { $line = [Console]::In.ReadLine() } catch { $line = $null }
    if ($null -eq $line) { Write-Host ''; return '' }
    return $line.Trim()
}

function Ask-YesNo {
    param([string]$Question, [bool]$DefaultYes = $false)
    $suffix = if ($DefaultYes) { '[Y/n]' } else { '[y/N]' }
    while ($true) {
        $answer = (Read-Answer ("{0} {1} " -f $Question, $suffix)).ToLowerInvariant()
        if ($answer -eq '') { return $DefaultYes }
        if ($answer -eq 'y' -or $answer -eq 'yes') { return $true }
        if ($answer -eq 'n' -or $answer -eq 'no') { return $false }
        Write-Host 'Please answer y or n.'
    }
}

function Test-PythonCandidate {
    param([string]$Exe, [string[]]$Prefix)
    $code = "import sys; print('%d.%d' % (sys.version_info[0], sys.version_info[1])); raise SystemExit(0 if sys.version_info >= (3, 7) else 1)"
    try {
        $prefix = @($Prefix)
        if ($prefix.Count -gt 0) { $out = & $Exe @prefix -c $code 2>$null }
        else { $out = & $Exe -c $code 2>$null }
        if ($LASTEXITCODE -eq 0) {
            $version = [string](@($out) | Select-Object -Last 1)
            return [pscustomobject]@{ Exe = $Exe; Prefix = $prefix; Version = $version }
        }
    } catch { }
    return $null
}

function Find-Python {
    $candidates = New-Object System.Collections.ArrayList
    foreach ($name in @('py', 'python', 'python3')) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd -and $cmd.Source) {
            if ($name -eq 'py') {
                [void]$candidates.Add([pscustomobject]@{ Exe = $cmd.Source; Prefix = @('-3') })
            } else {
                [void]$candidates.Add([pscustomobject]@{ Exe = $cmd.Source; Prefix = @() })
            }
        }
    }
    $roots = @()
    if ($env:LOCALAPPDATA) { $roots += (Join-Path $env:LOCALAPPDATA 'Programs\Python') }
    if ($env:ProgramFiles) { $roots += $env:ProgramFiles }
    if (${env:ProgramFiles(x86)}) { $roots += ${env:ProgramFiles(x86)} }
    foreach ($root in $roots) {
        if (-not (Test-Path -LiteralPath $root -PathType Container)) { continue }
        $dirs = @(Get-ChildItem -LiteralPath $root -Directory -Filter 'Python3*' -ErrorAction SilentlyContinue |
            Sort-Object Name -Descending)
        foreach ($dir in $dirs) {
            $exe = Join-Path $dir.FullName 'python.exe'
            if (Test-Path -LiteralPath $exe -PathType Leaf) {
                [void]$candidates.Add([pscustomobject]@{ Exe = $exe; Prefix = @() })
            }
        }
    }
    $seen = @{}
    foreach ($cand in $candidates) {
        $key = ($cand.Exe + '|' + (@($cand.Prefix) -join ' ')).ToLowerInvariant()
        if ($seen.ContainsKey($key)) { continue }
        $seen[$key] = $true
        $info = Test-PythonCandidate -Exe $cand.Exe -Prefix $cand.Prefix
        if ($info) { return $info }
    }
    return $null
}

function Invoke-Python {
    param([object]$Py, [string[]]$Arguments = @())
    $prefix = @($Py.Prefix)
    if ($prefix.Count -gt 0) { & $Py.Exe @prefix @Arguments }
    else { & $Py.Exe @Arguments }
}

function Find-Ollama {
    $cmd = Get-Command ollama -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($cmd -and $cmd.Source) { return $cmd.Source }
    $paths = @()
    if ($env:LOCALAPPDATA) { $paths += (Join-Path $env:LOCALAPPDATA 'Programs\Ollama\ollama.exe') }
    if ($env:ProgramFiles) { $paths += (Join-Path $env:ProgramFiles 'Ollama\ollama.exe') }
    foreach ($path in $paths) {
        if (Test-Path -LiteralPath $path -PathType Leaf) { return $path }
    }
    return $null
}

function Install-WithWinget {
    param([string]$PackageId)
    $winget = Get-Command winget -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $winget) {
        Write-Host 'winget was not found on this machine.' -ForegroundColor Yellow
        return $false
    }
    Write-Host ("Running: winget install --id {0} -e --source winget --accept-package-agreements --accept-source-agreements" -f $PackageId)
    & $winget.Source install --id $PackageId -e --source winget --accept-package-agreements --accept-source-agreements
    if ($LASTEXITCODE -ne 0) {
        Write-Host ("winget exited with code {0}." -f $LASTEXITCODE) -ForegroundColor Yellow
        return $false
    }
    return $true
}

Write-Host ''
Write-Host '=== ai-tester installer ===' -ForegroundColor Cyan
Write-Host ("Platform : Windows / PowerShell {0}" -f $PSVersionTable.PSVersion)
Write-Host ("Source   : {0} (branch {1})" -f $Repo, $Branch)

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
} catch { }

# ---------------------------------------------------------------------------
# Dependency 1: Python 3.7+
# ---------------------------------------------------------------------------
$python = Find-Python
if (-not $python) {
    Write-Host ''
    Write-Host 'Python 3.7+ is required and was not found.' -ForegroundColor Yellow
    if (Ask-YesNo 'Install Python 3.12 with winget now?' $false) {
        [void](Install-WithWinget -PackageId 'Python.Python.3.12')
        $python = Find-Python
    } else {
        Write-Host 'Skipped Python install. Install Python 3 from https://www.python.org/downloads/windows/ and re-run.' -ForegroundColor Yellow
    }
}
if (-not $python) {
    Write-Host 'ERROR: Python 3.7+ is missing, so ai-tester cannot be installed.' -ForegroundColor Red
    exit 1
}
Write-Host ("Python   : {0} ({1})" -f $python.Version, $python.Exe) -ForegroundColor Green

# ---------------------------------------------------------------------------
# Dependency 2: Ollama (needed to run models/tests)
# ---------------------------------------------------------------------------
$missingOllama = $false
$ollama = Find-Ollama
if (-not $ollama) {
    Write-Host ''
    Write-Host 'Ollama is not installed (needed to run models and tests).' -ForegroundColor Yellow
    if (Ask-YesNo 'Install Ollama with winget now?' $false) {
        [void](Install-WithWinget -PackageId 'Ollama.Ollama')
        $ollama = Find-Ollama
    } else {
        Write-Host 'Skipped Ollama install. You can install it later from https://ollama.com/download/windows.' -ForegroundColor Yellow
    }
}
if ($ollama) {
    Write-Host ("Ollama   : {0}" -f $ollama) -ForegroundColor Green
    try {
        $version = Invoke-RestMethod -Uri 'http://127.0.0.1:11434/api/version' -TimeoutSec 3
        if ($version.version) { Write-Host ("Ollama server: {0}" -f $version.version) -ForegroundColor Green }
    } catch {
        Write-Host 'Ollama is installed but its server is not answering at http://127.0.0.1:11434.' -ForegroundColor Yellow
        Write-Host 'Start the Ollama app (or run "ollama serve") before running benchmarks/tests.' -ForegroundColor Yellow
    }
} else {
    $missingOllama = $true
    Write-Host 'Ollama   : not installed (tests that use Ollama will not work until it is installed).' -ForegroundColor Yellow
}

# ---------------------------------------------------------------------------
# Destination and permission to download/install
# ---------------------------------------------------------------------------
if (-not $InstallDir) {
    $defaultDir = Join-Path $env:USERPROFILE 'ai-tester'
    $answer = Read-Answer ("Install ai-tester into [{0}]: " -f $defaultDir)
    if ($answer) { $InstallDir = $answer } else { $InstallDir = $defaultDir }
}
if ($InstallDir -eq '~') {
    $InstallDir = $env:USERPROFILE
} elseif ($InstallDir.StartsWith('~\') -or $InstallDir.StartsWith('~/')) {
    $InstallDir = Join-Path $env:USERPROFILE $InstallDir.Substring(2)
}
$InstallDir = [IO.Path]::GetFullPath($InstallDir)

if (Test-Path -LiteralPath $InstallDir) {
    if (-not (Test-Path -LiteralPath $InstallDir -PathType Container)) {
        Write-Host ("ERROR: install path exists and is not a folder: {0}" -f $InstallDir) -ForegroundColor Red
        exit 1
    }
    $existing = @(Get-ChildItem -LiteralPath $InstallDir -Force -ErrorAction SilentlyContinue)
    if ($existing.Count -gt 0) {
        Write-Host ("Folder already exists and is not empty: {0}" -f $InstallDir) -ForegroundColor Yellow
        if (-not (Ask-YesNo 'Install/update ai-tester files there? Same-name files are replaced; other files are kept.' $false)) {
            Write-Host 'Cancelled; nothing changed.' -ForegroundColor Yellow
            exit 1
        }
    }
}

if (-not (Ask-YesNo ("Download {0} branch '{1}' from GitHub and install into {2} now?" -f $Repo, $Branch, $InstallDir) $true)) {
    Write-Host 'Cancelled; nothing changed.' -ForegroundColor Yellow
    exit 1
}

# ---------------------------------------------------------------------------
# Download and install
# ---------------------------------------------------------------------------
$tempRoot = Join-Path ([IO.Path]::GetTempPath()) ('ai-tester-install-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
$exitCode = 0
try {
    $archive = Join-Path $tempRoot 'ai-tester.zip'
    $url = $Repo.TrimEnd('/') + '/archive/refs/heads/' + $Branch + '.zip'
    Write-Host ("Downloading {0}" -f $url)
    Invoke-WebRequest -Uri $url -OutFile $archive -UseBasicParsing -Headers @{ 'User-Agent' = 'ai-tester-installer' }
    if (-not (Test-Path -LiteralPath $archive -PathType Leaf) -or (Get-Item -LiteralPath $archive).Length -eq 0) {
        throw 'Download failed or produced an empty file.'
    }

    $helper = Join-Path $tempRoot 'extract_zip.py'
    [IO.File]::WriteAllText($helper, $ExtractScript, (New-Object Text.UTF8Encoding($false)))
    Invoke-Python $python @($helper, $archive, $InstallDir)
    if ($LASTEXITCODE -ne 0) {
        throw ("Installing files from the archive failed with exit code {0}" -f $LASTEXITCODE)
    }

    $installedRunner = Join-Path $InstallDir 'ollama-bench.py'
    if (-not (Test-Path -LiteralPath $installedRunner -PathType Leaf)) {
        throw 'Installation failed: ollama-bench.py is missing after copying.'
    }
    $null = Invoke-Python $python @($installedRunner, '--help')
    if ($LASTEXITCODE -ne 0) {
        throw ("Installed ollama-bench.py --help failed with exit code {0}" -f $LASTEXITCODE)
    }

    Write-Host ''
    Write-Host ("Installed ai-tester into: {0}" -f $InstallDir) -ForegroundColor Green
    Write-Host ("Files                    : {0}" -f @(Get-ChildItem -LiteralPath $InstallDir -Recurse -File -Force).Count)
    Write-Host ("Python                   : {0} ({1})" -f $python.Version, $python.Exe)
    if ($missingOllama) {
        Write-Host 'Ollama                   : missing (install before running tests)' -ForegroundColor Yellow
    } else {
        Write-Host ("Ollama                   : {0}" -f $ollama)
    }
    Write-Host ''
    Write-Host 'Next steps:'
    Write-Host ("  cd `"{0}`"" -f $InstallDir)
    Write-Host '  Read README.md and README-PORTABLE.md'
    Write-Host '  Run enter-prompt-models-spreadsheet-safe.bat or enter-prompt.bat for benchmarks'
} catch {
    Write-Host ("ERROR: {0}" -f $_.Exception.Message) -ForegroundColor Red
    $exitCode = 1
} finally {
    if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}
exit $exitCode
