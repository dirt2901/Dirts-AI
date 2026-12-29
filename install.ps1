# NIAH installer for Windows (PowerShell 5.1+).
#
# Pulls the NIAH files from the GitHub branch "niah", checks for required and
# optional dependencies, asks permission before installing anything, copies
# NIAH to a per-user install folder, and optionally adds it to the user PATH.
#
# Examples:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
#   .\install.ps1 -Dir C:\Tools\niah
#   .\install.ps1 -Src C:\path\to\niah-repo -NoDeps -NoPath
#   .\install.ps1 -Yes -NoPath
#
# Options:
#   -Dir DIR     Install folder (default: %LOCALAPPDATA%\Programs\niah)
#   -Src DIR     Use a local NIAH folder instead of downloading from GitHub
#   -Yes         Answer yes to all prompts (use carefully)
#   -NoDeps      Do not offer to install missing dependencies
#   -NoPath      Do not offer to add the install folder to the user PATH
[CmdletBinding()]
param(
    [string]$Dir = '',
    [string]$Src = '',
    [switch]$Yes,
    [switch]$NoDeps,
    [switch]$NoPath
)

$ErrorActionPreference = 'Stop'
try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}

$RepoRaw = 'https://raw.githubusercontent.com/dirt2901/Dirts-AI/niah'
$Files = @(
    'niah.py',
    'niah-probe.ps1',
    'niah.bat',
    'niah.sh',
    'niah.mac',
    'test-niah.py',
    'NIAH.md'
)

if (-not $Dir) {
    if ($env:LOCALAPPDATA) {
        $Dir = Join-Path $env:LOCALAPPDATA 'Programs\niah'
    } else {
        $Dir = Join-Path $env:USERPROFILE 'niah'
    }
}

function Confirm-Action {
    param([string]$Question)
    if ($Yes) { return $true }
    try {
        $answer = Read-Host "$Question [y/N]"
    } catch {
        return $false
    }
    return ($answer -match '^(?i:y|yes)$')
}

function Get-PythonInfo {
    $candidates = @()
    $candidates += ,@('py', '-3')
    $candidates += ,@('python')
    $candidates += ,@('python3')
    foreach ($cand in $candidates) {
        $exe = Get-Command $cand[0] -ErrorAction SilentlyContinue
        if (-not $exe) { continue }
        $prefix = @()
        if ($cand.Count -gt 1) { $prefix = $cand[1..($cand.Count - 1)] }
        try {
            $out = & $exe.Source @prefix -c "import sys; print('%d.%d.%d' % sys.version_info[:3]); raise SystemExit(0 if sys.version_info >= (3,7) else 2)" 2>$null
            if ($LASTEXITCODE -eq 0) {
                $version = ($out | Select-Object -First 1)
                return [pscustomobject]@{ Exe = $exe.Source; Prefix = $prefix; Version = [string]$version }
            }
        } catch {}
    }
    return $null
}

function Get-WinPackageManager {
    if (Get-Command winget -ErrorAction SilentlyContinue) { return 'winget' }
    if (Get-Command choco -ErrorAction SilentlyContinue) { return 'choco' }
    if (Get-Command scoop -ErrorAction SilentlyContinue) { return 'scoop' }
    return $null
}

function Install-PythonWithManager {
    param([string]$Manager)
    switch ($Manager) {
        'winget' {
            foreach ($id in @('Python.Python.3.13', 'Python.Python.3.12')) {
                & winget install -e --id $id --accept-source-agreements --accept-package-agreements
                if ($LASTEXITCODE -eq 0) { return $true }
            }
            return $false
        }
        'choco' {
            & choco install python -y
            return ($LASTEXITCODE -eq 0)
        }
        'scoop' {
            & scoop install python
            return ($LASTEXITCODE -eq 0)
        }
    }
    return $false
}

function Install-SmartctlWithManager {
    param([string]$Manager)
    switch ($Manager) {
        'winget' {
            & winget install -e --id smartmontools.smartmontools --accept-source-agreements --accept-package-agreements
            return ($LASTEXITCODE -eq 0)
        }
        'choco' {
            & choco install smartmontools -y
            return ($LASTEXITCODE -eq 0)
        }
        'scoop' {
            & scoop install smartmontools
            return ($LASTEXITCODE -eq 0)
        }
    }
    return $false
}

Write-Host 'NIAH installer'
Write-Host '=============='
Write-Host "Target folder: $Dir"

# --- Required dependency: Python 3.7+ -------------------------------------
$py = Get-PythonInfo
if (-not $py) {
    Write-Host ''
    Write-Host 'Required dependency missing: Python 3.7 or newer.'
    if ($NoDeps) {
        Write-Host 'Automatic dependency installation is disabled (-NoDeps).'
        Write-Host 'Install Python from https://www.python.org/downloads/ and run the installer again.'
        exit 1
    }
    $manager = Get-WinPackageManager
    if (-not $manager) {
        Write-Host 'No supported package manager (winget, choco, scoop) was found.'
        Write-Host 'Install Python 3.7+ from https://www.python.org/downloads/ (check "Add python.exe to PATH") and run the installer again.'
        exit 1
    }
    if (-not (Confirm-Action "Install Python 3.7+ now using $manager?")) {
        Write-Host 'Skipped. Python 3.7+ is required to run NIAH. Install it and run the installer again.'
        exit 1
    }
    Write-Host "Installing Python using $manager..."
    $ok = Install-PythonWithManager $manager
    if (-not $ok) {
        Write-Host 'Automatic Python installation did not complete. Install it from https://www.python.org/downloads/ and run the installer again.'
        exit 1
    }
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
                [Environment]::GetEnvironmentVariable('Path', 'User')
    $py = Get-PythonInfo
    if (-not $py) {
        $found = Get-ChildItem (Join-Path $env:LOCALAPPDATA 'Programs\Python\Python3*\python.exe') -ErrorAction SilentlyContinue |
            Sort-Object FullName -Descending | Select-Object -First 1
        if ($found) {
            $py = [pscustomobject]@{ Exe = $found.FullName; Prefix = @(); Version = 'newly installed' }
        }
    }
    if (-not $py) {
        Write-Host 'Python was installed but is not visible in this window yet. Open a new terminal and run the installer again.'
        exit 1
    }
}
Write-Host "Python found: $($py.Version) ($($py.Exe))"

# --- Optional dependency: smartctl (smartmontools) ------------------------
if (-not $NoDeps) {
    if (-not (Get-Command smartctl -ErrorAction SilentlyContinue)) {
        Write-Host ''
        Write-Host 'Optional dependency missing: smartctl (smartmontools) - disk SMART health checks will be skipped.'
        $manager = Get-WinPackageManager
        if ($manager) {
            if (Confirm-Action "Install smartmontools (optional) now using $manager?") {
                Write-Host "Installing smartmontools using $manager..."
                $ok = Install-SmartctlWithManager $manager
                if ($ok) {
                    Write-Host 'smartmontools installed (a new terminal may be needed for smartctl to appear on PATH).'
                } else {
                    Write-Host 'Optional smartmontools install did not complete; continuing without it.'
                }
            }
        } else {
            Write-Host 'No package manager found; install smartmontools manually if you want disk-health checks.'
        }
    }
}

# --- Fetch or use local source --------------------------------------------
$stage = $null
try {
    if ($Src) {
        if (-not (Test-Path -LiteralPath $Src -PathType Container)) {
            throw "Source folder not found: $Src"
        }
        $sourceDir = (Resolve-Path -LiteralPath $Src).Path
        Write-Host "Source: local folder $sourceDir"
    } else {
        $sourceDir = Join-Path $env:TEMP ('niah-download-' + [guid]::NewGuid().ToString('N'))
        $stage = $sourceDir
        New-Item -ItemType Directory -Force -Path $sourceDir | Out-Null
        Write-Host "Downloading NIAH from GitHub: $RepoRaw"
        foreach ($file in $Files) {
            $url = "$RepoRaw/$file"
            $dest = Join-Path $sourceDir $file
            try {
                Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $dest -ErrorAction Stop
            } catch {
                throw "Download failed for $url : $($_.Exception.Message)"
            }
            if (-not (Test-Path -LiteralPath $dest) -or (Get-Item -LiteralPath $dest).Length -eq 0) {
                throw "Downloaded file is missing or empty: $file"
            }
        }
    }

    foreach ($file in $Files) {
        $candidate = Join-Path $sourceDir $file
        if (-not (Test-Path -LiteralPath $candidate)) {
            throw "Required NIAH file not found in source: $candidate"
        }
    }

    if (-not (Test-Path -LiteralPath $Dir)) {
        New-Item -ItemType Directory -Force -Path $Dir | Out-Null
    }
    foreach ($file in $Files) {
        Copy-Item -LiteralPath (Join-Path $sourceDir $file) -Destination (Join-Path $Dir $file) -Force
    }
    $marker = [ordered]@{
        name      = 'niah'
        branch    = 'niah'
        source    = $RepoRaw
        installed = (Get-Date).ToString('o')
        files     = $Files
    }
    $marker | ConvertTo-Json -Depth 4 | Set-Content -Encoding UTF8 -Path (Join-Path $Dir 'install.json')
} finally {
    if ($stage -and (Test-Path -LiteralPath $stage)) {
        Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue
    }
}

# --- Smoke test ------------------------------------------------------------
$installedPy = Join-Path $Dir 'niah.py'
$smokeArgs = @()
if ($py.Prefix) { $smokeArgs += $py.Prefix }
$smokeOut = & $py.Exe @smokeArgs $installedPy --version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "Smoke test failed: $smokeOut"
    exit 1
}
Write-Host ''
Write-Host "Installed NIAH to: $Dir"

# --- Optional user PATH entry ---------------------------------------------
if (-not $NoPath) {
    if (Confirm-Action "Add $Dir to your user PATH so 'niah' can be run from a new terminal?") {
        try {
            $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
            if (-not $userPath) { $userPath = '' }
            $entries = @($userPath -split ';' | Where-Object { $_ -and $_.Trim() })
            $already = $false
            foreach ($entry in $entries) {
                if ($entry.TrimEnd('\').ToLowerInvariant() -eq $Dir.TrimEnd('\').ToLowerInvariant()) {
                    $already = $true
                    break
                }
            }
            if ($already) {
                Write-Host 'The install folder is already on the user PATH.'
            } else {
                $newPath = if ($userPath.TrimEnd(';')) { $userPath.TrimEnd(';') + ';' + $Dir } else { $Dir }
                [Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
                Write-Host 'Added to the user PATH. Open a new terminal to use it.'
            }
        } catch {
            Write-Host "Could not update the user PATH automatically: $($_.Exception.Message)"
        }
    }
}

Write-Host ''
Write-Host 'Run NIAH:'
Write-Host "  $(Join-Path $Dir 'niah.bat')"
Write-Host 'Or from a new terminal after adding to PATH:'
Write-Host '  niah'
Write-Host ''
Write-Host 'Done.'
