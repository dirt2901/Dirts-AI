#Requires -Version 5.1
<#
.SYNOPSIS
    Finder launcher for Windows.

.DESCRIPTION
    Checks required file prerequisites (Python 3.9+, Fossil 2.26+, and
    finder.py), prompts to run the Finder installer when something is missing
    or outdated, tests that finder.py is operational, then runs finder.py with
    the original arguments.

    Installed prerequisite paths recorded in install.json are preferred, then
    FINDER_PYTHON/FINDER_FOSSIL, PATH, and common install locations.
#>

$ErrorActionPreference = 'Stop'

$AppDir = $PSScriptRoot
$MarkerPath = Join-Path $AppDir 'install.json'
$FinderPy = Join-Path $AppDir 'finder.py'
$Installer = Join-Path $AppDir 'install.ps1'
$MinimumPythonVersion = [version]'3.9'
$MinimumFossilVersion = [version]'2.26'

$script:MarkerData = $null
$script:OldPython = $null
$script:OldFossil = $null

function Read-Answer {
    param([string]$Prompt)
    Write-Host -NoNewline $Prompt
    try { $line = [Console]::In.ReadLine() } catch { return $null }
    if ($null -eq $line) { Write-Host ''; return $null }
    return $line.Trim()
}

function Ask-YesNo {
    param([string]$Question, [bool]$DefaultYes = $false)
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

function Read-Marker {
    $script:MarkerData = $null
    if (-not (Test-Path -LiteralPath $MarkerPath -PathType Leaf)) { return }
    try {
        $raw = [IO.File]::ReadAllText($MarkerPath, [Text.Encoding]::UTF8)
        $data = $raw | ConvertFrom-Json
        if ($data -and $data.product -eq 'Finder') {
            $script:MarkerData = $data
        }
    } catch {
        $script:MarkerData = $null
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
        }
    } catch {
        return $null
    }
}

function Find-Python {
    $script:OldPython = $null
    $candidates = New-Object System.Collections.Generic.List[object]
    if ($script:MarkerData -and $script:MarkerData.python_path) {
        [void]$candidates.Add([pscustomobject]@{ Exe = [string]$script:MarkerData.python_path; Prefix = @() })
    }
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
    foreach ($candidate in $candidates) {
        if (-not $candidate.Exe) { continue }
        $key = ($candidate.Exe + '|' + (@($candidate.Prefix) -join ' ')).ToLowerInvariant()
        if ($seen.ContainsKey($key)) { continue }
        $seen[$key] = $true
        $info = Get-PythonCandidate -Exe $candidate.Exe -Prefix @($candidate.Prefix)
        if (-not $info) { continue }
        if ($info.Supported) { return $info }
        if (-not $script:OldPython) { $script:OldPython = $info }
    }
    return $null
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
        }
    } catch {
        return $null
    }
}

function Find-Fossil {
    $script:OldFossil = $null
    $candidates = New-Object System.Collections.Generic.List[string]
    if ($script:MarkerData -and $script:MarkerData.fossil_path) {
        [void]$candidates.Add([string]$script:MarkerData.fossil_path)
    }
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
    foreach ($candidate in $candidates) {
        if (-not $candidate) { continue }
        $key = $candidate.ToLowerInvariant()
        if ($seen.ContainsKey($key)) { continue }
        $seen[$key] = $true
        $info = Get-FossilCandidate -ExePath $candidate
        if (-not $info) { continue }
        if ($info.Supported) { return $info }
        if (-not $script:OldFossil) { $script:OldFossil = $info }
    }
    return $null
}

function Get-InstallerCommand {
    return ('powershell -NoProfile -ExecutionPolicy Bypass -File "{0}"' -f $Installer)
}

function Read-MenuKey {
    $esc = [string][char]27
    if (-not [Console]::IsInputRedirected) {
        try {
            $keyInfo = [Console]::ReadKey($true)
            if ($keyInfo.Key -eq [ConsoleKey]::Escape) { return $esc }
            return [string]$keyInfo.KeyChar
        } catch { }
    }
    $line = Read-Answer -Prompt ''
    if ($null -eq $line) { return $null }
    if ($line -eq $esc -or $line -eq 'q' -or $line -eq 'Q' -or $line -eq 'quit') { return $esc }
    if ($line.Length -eq 0) { return '' }
    return [string]$line[0]
}

function Invoke-FinderMenuCommand {
    param([string[]]$CommandArgs)
    & $script:PythonExe $script:FinderPyPath @CommandArgs
    $code = $LASTEXITCODE
    if ($null -eq $code) { $code = 0 }
    if ($code -ne 0) {
        Write-Host ('Command exited with status {0}.' -f $code) -ForegroundColor Yellow
    }
}

function Show-FinderMenu {
    $esc = [string][char]27
    while ($true) {
        Write-Host ''
        Write-Host '=== Finder ===' -ForegroundColor Cyan
        Write-Host '  1) Open Finder web page        (open)'
        Write-Host '  2) Check for changes / rescan  (scan)'
        Write-Host '  3) Find files                  (find)'
        Write-Host '  4) Show latest changes         (changes)'
        Write-Host '  5) Find duplicates             (duplicates)'
        Write-Host '  6) Show status                 (status)'
        Write-Host '  7) Add a folder                (add)'
        Write-Host '  8) Remove a folder             (remove)'
        Write-Host '  9) Run doctor                  (doctor)'
        Write-Host '  h) Show history                (history)'
        Write-Host '  ?) Show all Finder commands    (--help)'
        Write-Host ' Esc) Exit'
        Write-Host -NoNewline 'Select 1-9, h, ?, or Esc: '
        $key = Read-MenuKey
        Write-Host ''
        if ($null -eq $key) {
            Write-Host 'Exiting.'
            return
        }
        if ($key -eq $esc) {
            Write-Host 'Exiting.'
            return
        }
        $norm = $key.ToLowerInvariant()
        switch ($norm) {
            'q' { Write-Host 'Exiting.'; return }
            'quit' { Write-Host 'Exiting.'; return }
            '1' { Invoke-FinderMenuCommand -CommandArgs @('open') }
            'o' { Invoke-FinderMenuCommand -CommandArgs @('open') }
            '2' { Invoke-FinderMenuCommand -CommandArgs @('scan') }
            's' { Invoke-FinderMenuCommand -CommandArgs @('scan') }
            '3' {
                $query = Read-Answer -Prompt 'Search query (blank cancels): '
                if ($null -eq $query) {
                    Write-Host ''
                    Write-Host 'Exiting.'
                    return
                }
                if ($query -ne '') {
                    Invoke-FinderMenuCommand -CommandArgs @('find', $query)
                } else {
                    Write-Host 'Cancelled.'
                }
            }
            'f' {
                $query = Read-Answer -Prompt 'Search query (blank cancels): '
                if ($null -eq $query) {
                    Write-Host ''
                    Write-Host 'Exiting.'
                    return
                }
                if ($query -ne '') {
                    Invoke-FinderMenuCommand -CommandArgs @('find', $query)
                } else {
                    Write-Host 'Cancelled.'
                }
            }
            '4' { Invoke-FinderMenuCommand -CommandArgs @('changes') }
            'c' { Invoke-FinderMenuCommand -CommandArgs @('changes') }
            '5' { Invoke-FinderMenuCommand -CommandArgs @('duplicates') }
            'd' { Invoke-FinderMenuCommand -CommandArgs @('duplicates') }
            '6' { Invoke-FinderMenuCommand -CommandArgs @('status') }
            't' { Invoke-FinderMenuCommand -CommandArgs @('status') }
            '7' {
                $folder = Read-Answer -Prompt 'Folder path to add: '
                if ($null -eq $folder) {
                    Write-Host ''
                    Write-Host 'Exiting.'
                    return
                }
                if ($folder -ne '') {
                    Invoke-FinderMenuCommand -CommandArgs @('add', $folder)
                } else {
                    Write-Host 'Cancelled.'
                }
            }
            'a' {
                $folder = Read-Answer -Prompt 'Folder path to add: '
                if ($null -eq $folder) {
                    Write-Host ''
                    Write-Host 'Exiting.'
                    return
                }
                if ($folder -ne '') {
                    Invoke-FinderMenuCommand -CommandArgs @('add', $folder)
                } else {
                    Write-Host 'Cancelled.'
                }
            }
            '8' {
                $target = Read-Answer -Prompt 'Folder path or root id to remove: '
                if ($null -eq $target) {
                    Write-Host ''
                    Write-Host 'Exiting.'
                    return
                }
                if ($target -ne '') {
                    Invoke-FinderMenuCommand -CommandArgs @('remove', $target)
                } else {
                    Write-Host 'Cancelled.'
                }
            }
            'r' {
                $target = Read-Answer -Prompt 'Folder path or root id to remove: '
                if ($null -eq $target) {
                    Write-Host ''
                    Write-Host 'Exiting.'
                    return
                }
                if ($target -ne '') {
                    Invoke-FinderMenuCommand -CommandArgs @('remove', $target)
                } else {
                    Write-Host 'Cancelled.'
                }
            }
            '9' { Invoke-FinderMenuCommand -CommandArgs @('doctor') }
            'h' { Invoke-FinderMenuCommand -CommandArgs @('history') }
            '?' { Invoke-FinderMenuCommand -CommandArgs @('--help') }
            '' { }
            default { Write-Host ('Unknown option: {0}' -f $key) -ForegroundColor Yellow }
        }
    }
}

# ---------------------------------------------------------------------------
# Startup checks: prerequisites + Finder operational test
# ---------------------------------------------------------------------------
$attempt = 0
while ($true) {
    $attempt++
    Read-Marker
    $python = Find-Python
    $fossil = Find-Fossil
    $problems = New-Object System.Collections.Generic.List[string]

    if (-not $python) {
        if ($script:OldPython) {
            [void]$problems.Add(('Python {0} at {1} is older than 3.9 (upgrade needed)' -f $script:OldPython.VersionText, $script:OldPython.Path))
        } else {
            [void]$problems.Add('Python 3.9+ was not found')
        }
    }
    if (-not $fossil) {
        if ($script:OldFossil) {
            [void]$problems.Add(('Fossil {0} at {1} is older than 2.26 (upgrade needed)' -f $script:OldFossil.VersionText, $script:OldFossil.Path))
        } else {
            [void]$problems.Add('Fossil 2.26+ was not found')
        }
    }
    if (-not (Test-Path -LiteralPath $FinderPy -PathType Leaf)) {
        [void]$problems.Add(('Finder application file finder.py is missing ({0})' -f $FinderPy))
    } elseif ($python) {
        try {
            $opOutput = @(& $python.Path $FinderPy '--version' 2>&1)
            $opCode = $LASTEXITCODE
        } catch {
            $opCode = 1
            $opOutput = @($_.Exception.Message)
        }
        if ($opCode -ne 0) {
            $first = ($opOutput | ForEach-Object { [string]$_ } | Where-Object { $_ -ne '' } | Select-Object -First 1)
            if ($first) {
                [void]$problems.Add(('Finder operational test failed (finder.py --version): {0}' -f $first))
            } else {
                [void]$problems.Add('Finder operational test failed (finder.py --version)')
            }
        }
    }

    if ($problems.Count -eq 0) { break }

    Write-Host 'Finder cannot start because prerequisite checks failed:' -ForegroundColor Yellow
    foreach ($problem in $problems) {
        Write-Host ('  - {0}' -f $problem) -ForegroundColor Yellow
    }
    if ($attempt -ge 2) {
        Write-Host 'The installer did not resolve the problems. Run it again and review its output:' -ForegroundColor Yellow
        Write-Host ('  {0}' -f (Get-InstallerCommand))
        exit 1
    }
    if (-not (Ask-YesNo -Question 'Run the Finder installer now?' -DefaultYes $true)) {
        Write-Host 'Run the installer when ready:'
        Write-Host ('  {0}' -f (Get-InstallerCommand))
        exit 1
    }
    if (-not (Test-Path -LiteralPath $Installer -PathType Leaf)) {
        Write-Host ('ERROR: installer not found next to this launcher: {0}' -f $Installer) -ForegroundColor Red
        Write-Host 'Place install.ps1 beside finder.ps1, or reinstall Finder from the GitHub branch.' -ForegroundColor Yellow
        exit 1
    }
    Write-Host ('Running installer: {0}' -f $Installer)
    $hostExe = $null
    try { $hostExe = (Get-Process -Id $PID).Path } catch { }
    if (-not $hostExe) { $hostExe = 'powershell.exe' }
    $installerArgs = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $Installer)
    if (Test-Path -LiteralPath $MarkerPath -PathType Leaf) {
        $installerArgs += @('-InstallDir', $AppDir)
    }
    & $hostExe @installerArgs
    $installCode = $LASTEXITCODE
    if ($installCode -ne 0) {
        Write-Host ('ERROR: Finder installer failed with exit code {0}; Finder was not started.' -f $installCode) -ForegroundColor Red
        exit 1
    }
}

if ($args.Count -gt 0) {
    try {
        & $python.Path $FinderPy @args
        $launchCode = $LASTEXITCODE
    } catch {
        Write-Host ('ERROR: could not start finder.py: {0}' -f $_.Exception.Message) -ForegroundColor Red
        exit 1
    }
    if ($null -eq $launchCode) { $launchCode = 0 }
    exit $launchCode
}

Write-Host 'Finder operational check: OK'
$script:PythonExe = $python.Path
$script:FinderPyPath = $FinderPy
Show-FinderMenu
exit 0
