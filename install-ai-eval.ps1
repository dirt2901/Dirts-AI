#Requires -Version 5.1
<#
.SYNOPSIS
    Check AI-Eval / grade-vm-testing dependencies, ask permission before any
    installation, and publish a portable copy to Z:\AI-Eval.

.DESCRIPTION
    The installer never installs a missing dependency without asking first.
    Pressing Enter or answering anything other than y/yes declines that install.

    Required dependencies:
      - Windows 11 host with Administrator rights
      - PowerShell 5.1+
      - Python 3.7+
      - Hyper-V Windows feature + Hyper-V PowerShell module
      - Hyper-V VMs Win11, Linux and GhostBSD + Default Switch
      - tar.exe (Windows 11 built-in)

    Optional dependencies:
      - Git / Git Bash (used by verify-steps-1-5 for POSIX syntax checks)
      - Ollama local server (used by benchmark/model helper scripts)

    By default the portable copy is a small installer-only payload
    (install-ai-eval.ps1 + install-ai-eval.bat). When the installer runs and
    workflow files are missing, it pulls them from GitHub (-RepoUrl/-Branch) into
    the installer folder. Use -FullPortable to publish all workflow files instead,
    or -NoGitHubFetch to disable downloads.

.PARAMETER CheckOnly
    Only check/report. Never install anything and do not update the portable copy.

.PARAMETER PortableOnly
    Only publish the portable copy to -PortableRoot and exit.

.PARAMETER FullPortable
    Publish the complete workflow (full copy) instead of the minimal installer-only
    payload. The full copy excludes runtime data (debug-runs, gforth-vm-testing-work,
    http-server), machine-local configs, and git metadata.

.PARAMETER PullLatest
    Re-download and overwrite workflow files from GitHub even if they exist.

.PARAMETER FetchOnly
    Pull the workflow files from GitHub into this folder and exit.

.PARAMETER NoGitHubFetch
    Do not download missing workflow files from GitHub.

.PARAMETER NoPortableCopy
    Skip publishing the portable copy.
#>
[CmdletBinding()]
param(
    [string]$PortableRoot = 'Z:\AI-Eval',
    [string]$RepoUrl = 'https://github.com/dirt2901/Dirts-AI',
    [string]$Branch = 'AI-Eval',
    [switch]$CheckOnly,
    [switch]$PortableOnly,
    [switch]$FullPortable,
    [switch]$MinimalPortable,
    [switch]$NoPortableCopy,
    [switch]$NoGitHubFetch,
    [switch]$PullLatest,
    [switch]$FetchOnly
)

$ErrorActionPreference = 'Stop'
$ScriptRoot = $PSScriptRoot
$script:Passed = 0
$script:Failed = 0
$script:Warned = 0
$script:Skipped = 0
$script:RebootRequired = $false
$script:LogPath = Join-Path $env:TEMP ("install-ai-eval-{0}.log" -f (Get-Date -Format 'yyyyMMdd-HHmmss'))

function Write-Log {
    param([string]$Message, [string]$Level = 'INFO')
    $line = "[{0}] [{1}] {2}" -f (Get-Date -Format 'HH:mm:ss'), $Level, $Message
    Write-Host $line
    try { Add-Content -LiteralPath $script:LogPath -Value $line -Encoding UTF8 } catch { }
}

function Add-Check {
    param([string]$Name, [string]$Status, [string]$Detail = '')
    switch ($Status) {
        'PASS' { $script:Passed++ }
        'FAIL' { $script:Failed++ }
        'WARN' { $script:Warned++ }
        'SKIP' { $script:Skipped++ }
    }
    $text = "[{0}] {1}{2}" -f $Status, $Name, $(if ($Detail) { " :: $Detail" } else { '' })
    if ($Status -eq 'FAIL') { Write-Log $text 'ERROR' } elseif ($Status -eq 'WARN') { Write-Log $text 'WARN' } else { Write-Log $text 'INFO' }
}

function Test-IsAdmin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $pr = New-Object Security.Principal.WindowsPrincipal($id)
    return $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Confirm-InstallPermission {
    param([string]$Dependency, [string]$Action)
    if ($CheckOnly) {
        Write-Log ("Missing {0}; -CheckOnly so no installation was attempted. Proposed action: {1}" -f $Dependency, $Action) 'WARN'
        return $false
    }
    Write-Host ""
    Write-Host ("MISSING DEPENDENCY: {0}" -f $Dependency)
    Write-Host ("Proposed action   : {0}" -f $Action)
    $answer = Read-Host "Allow this installation/change? Type y to allow, anything else declines [y/N]"
    if ($null -eq $answer) { $answer = '' }
    return ($answer.Trim().ToLowerInvariant() -in @('y', 'yes'))
}

function Invoke-WingetInstall {
    param([string]$Id, [string]$Label)
    $winget = Get-Command winget.exe, winget -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $winget) {
        Add-Check ("Install {0}" -f $Label) 'FAIL' 'winget not found; install manually'
        return $false
    }
    $args = @('install', '--id', $Id, '-e', '--source', 'winget', '--accept-package-agreements', '--accept-source-agreements')
    Write-Log ("Running: winget {0}" -f ($args -join ' '))
    $out = & $winget.Source @args 2>&1
    $code = $LASTEXITCODE
    foreach ($line in @($out)) { if (("$line").Trim()) { Write-Log ("  " + [string]$line) } }
    Write-Log ("winget exit code: {0}" -f $code)
    return ($code -eq 0)
}

function Find-Python {
    $candidates = @()
    foreach ($name in @('python.exe', 'python3.exe')) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd) { $candidates += [pscustomobject]@{ Exe = $cmd.Source; Prefix = @(); Label = $name } }
    }
    $py = Get-Command py.exe, py -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($py) { $candidates += [pscustomobject]@{ Exe = $py.Source; Prefix = @('-3'); Label = 'py -3' } }
    foreach ($base in @("$env:LOCALAPPDATA\Programs\Python", "$env:ProgramFiles\Python")) {
        if (Test-Path -LiteralPath $base) {
            foreach ($exe in @(Get-ChildItem -LiteralPath $base -Recurse -Filter python.exe -ErrorAction SilentlyContinue | Sort-Object FullName -Descending | Select-Object -First 3)) {
                $candidates += [pscustomobject]@{ Exe = $exe.FullName; Prefix = @(); Label = $exe.FullName }
            }
        }
    }
    foreach ($c in $candidates) {
        try {
            $probe = @($c.Prefix) + @('-c', 'import sys; print(*sys.version_info[:3], sep=chr(46))')
            $out = & $c.Exe @probe 2>&1
            if ($LASTEXITCODE -ne 0) { continue }
            $text = (($out | ForEach-Object { [string]$_ }) -join "`n").Trim()
            $version = ($text -split "`r?`n" | Where-Object { $_ -match '^\d+\.\d+\.\d+' } | Select-Object -Last 1)
            if (-not $version) { continue }
            $parts = $version.Split('.')
            $major = [int]$parts[0]; $minor = [int]$parts[1]
            if ($major -eq 3 -and $minor -ge 7) {
                return [pscustomobject]@{ Exe = $c.Exe; Prefix = @($c.Prefix); Version = $version; Label = $c.Label }
            }
        } catch { }
    }
    return $null
}

$workflowFiles = @(
    'evaluate-results.py',
    'grade-vm-testing.ps1',
    'grade-vm-testing.bat',
    'step-3-server.py',
    'step-5-build.ps1',
    'verify-steps-1-5.ps1',
    'step-1.bat',
    'step-2.bat',
    'step-3.bat',
    'step-4.bat',
    'step-5.bat',
    'test-vm-grading.ps1',
    'test-vm-grading.bat',
    'cleanup-step6.ps1',
    'cleanup-step6.bat'
)

function Get-AIEvalFilesFromGitHub {
    param([string]$RepoUrl, [string]$Branch, [string]$Destination, [switch]$Overwrite)
    $repo = $RepoUrl.TrimEnd('/')
    if ($repo -match '\.git$') { $repo = $repo -replace '\.git$', '' }
    $archiveUrl = "$repo/archive/refs/heads/$Branch.zip"
    $tmp = Join-Path $env:TEMP ("ai-eval-github-" + [guid]::NewGuid().ToString('N'))
    try {
        New-Item -ItemType Directory -Path $tmp -Force | Out-Null
        $zip = Join-Path $tmp 'source.zip'
        Write-Log "Downloading workflow files from GitHub: $archiveUrl"
        Invoke-WebRequest -UseBasicParsing -Uri $archiveUrl -OutFile $zip -TimeoutSec 60 -ErrorAction Stop
        $extract = Join-Path $tmp 'extract'
        Expand-Archive -LiteralPath $zip -DestinationPath $extract -Force -ErrorAction Stop
        $root = Get-ChildItem -LiteralPath $extract -Directory | Select-Object -First 1
        if (-not $root) { throw 'GitHub archive had no root folder.' }
        foreach ($must in @('evaluate-results.py', 'grade-vm-testing.ps1', 'step-3-server.py')) {
            if (-not (Test-Path -LiteralPath (Join-Path $root.FullName $must) -PathType Leaf)) {
                throw "GitHub archive did not contain required file: $must"
            }
        }
        $copied = 0; $skipped = 0
        foreach ($f in @(Get-ChildItem -LiteralPath $root.FullName -Recurse -File -Force -ErrorAction SilentlyContinue)) {
            $rel = $f.FullName.Substring($root.FullName.Length).TrimStart('\', '/')
            # Never overwrite the installer that is currently running.
            if ($rel -ieq 'install-ai-eval.ps1' -or $rel -ieq 'install-ai-eval.bat') { continue }
            $target = Join-Path $Destination $rel
            if ((Test-Path -LiteralPath $target -PathType Leaf) -and -not $Overwrite) { $skipped++; continue }
            $parent = Split-Path -Parent $target
            if (-not (Test-Path -LiteralPath $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
            Copy-Item -LiteralPath $f.FullName -Destination $target -Force
            $copied++
        }
        Write-Log ("GitHub workflow sync complete: copied={0}, skipped_existing={1} from {2}" -f $copied, $skipped, $archiveUrl)
        return [pscustomobject]@{ Success = $true; Copied = $copied; Skipped = $skipped; Url = $archiveUrl }
    } catch {
        Write-Log ("GitHub download failed: {0}" -f $_.Exception.Message) 'ERROR'
        return [pscustomobject]@{ Success = $false; Copied = 0; Skipped = 0; Url = $archiveUrl; Error = $_.Exception.Message }
    } finally {
        Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
    }
}

function Publish-PortableCopy {
    param([string]$Source, [string]$Destination)
    if ($NoPortableCopy) {
        Write-Log 'Portable copy skipped (-NoPortableCopy).' 'WARN'
        return
    }
    $useMinimal = -not $FullPortable
    try {
        $srcFull = (Resolve-Path -LiteralPath $Source).Path.TrimEnd('\')
        $destFull = [IO.Path]::GetFullPath($Destination).TrimEnd('\')
        if ($srcFull -ieq $destFull) {
            Write-Log ("Portable source and destination are the same folder: {0}" -f $destFull)
            Add-Check 'Portable copy' 'PASS' 'already running from portable location'
            return
        }
        $destParent = Split-Path -Parent $destFull
        if (-not (Test-Path -LiteralPath $destParent)) {
            Add-Check 'Portable copy' 'WARN' ("destination drive/parent not reachable: {0}" -f $destParent)
            return
        }
        New-Item -ItemType Directory -Path $destFull -Force | Out-Null
        $manifestDest = Join-Path $destFull 'PORTABLE-MANIFEST.txt'
        $minimalKeep = @('install-ai-eval.ps1', 'install-ai-eval.bat')
        if ($useMinimal -and (Test-Path -LiteralPath $manifestDest -PathType Leaf)) {
            # Remove files from a previous full portable copy that are not part of the minimal payload.
            $keepSet = @{}
            foreach ($k in $minimalKeep) { $keepSet[$k.ToLowerInvariant()] = $true }
            foreach ($line in @(Get-Content -LiteralPath $manifestDest -ErrorAction SilentlyContinue)) {
                $m = [regex]::Match($line, '^[0-9a-fA-F]{64}\s+(.+)$')
                if (-not $m.Success) { continue }
                $rel = $m.Groups[1].Value.Trim()
                if ($keepSet.ContainsKey($rel.ToLowerInvariant())) { continue }
                $old = Join-Path $destFull $rel
                if (Test-Path -LiteralPath $old -PathType Leaf) { Remove-Item -LiteralPath $old -Force -ErrorAction SilentlyContinue }
            }
            # Remove now-empty subdirectories left behind.
            foreach ($d in @(Get-ChildItem -LiteralPath $destFull -Recurse -Directory -Force | Sort-Object { $_.FullName.Length } -Descending)) {
                if (@(Get-ChildItem -LiteralPath $d.FullName -Force -ErrorAction SilentlyContinue).Count -eq 0) {
                    Remove-Item -LiteralPath $d.FullName -Force -ErrorAction SilentlyContinue
                }
            }
        }
        $files = @()
        if ($useMinimal) {
            $files = @(Get-ChildItem -LiteralPath $srcFull -File -Force -ErrorAction SilentlyContinue | Where-Object { $minimalKeep -contains $_.Name })
        } else {
            $files = @(Get-ChildItem -LiteralPath $srcFull -Recurse -File -Force -ErrorAction SilentlyContinue)
        }
        $excludeDirs = @('.git', '__pycache__', 'debug-runs', 'gforth-vm-testing-work', 'http-server')
        $excludeFiles = @('step-4-commands.txt', 'test-vm-grading.config.json', 'grade-vm-testing.config.json', 'PORTABLE-MANIFEST.txt')
        $copied = 0
        $manifest = New-Object System.Collections.Generic.List[string]
        foreach ($f in $files) {
            $rel = $f.FullName.Substring($srcFull.Length).TrimStart('\', '/')
            $parts = $rel -split '[\\/]'
            if (-not $useMinimal) {
                if ($parts | Where-Object { $excludeDirs -contains $_ }) { continue }
                if ($excludeFiles -contains $f.Name) { continue }
            }
            $target = Join-Path $destFull $rel
            $parent = Split-Path -Parent $target
            if (-not (Test-Path -LiteralPath $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
            Copy-Item -LiteralPath $f.FullName -Destination $target -Force
            $copied++
            $hash = (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash.ToLowerInvariant()
            $manifest.Add(('{0}  {1}' -f $hash, ($rel -replace '\\', '/')))
        }
        $manifest | Sort-Object | Set-Content -LiteralPath $manifestDest -Encoding ASCII
        $modeLabel = if ($useMinimal) { 'minimal' } else { 'full' }
        Write-Log ("Published {0} portable copy: {1} files -> {2}" -f $modeLabel, $copied, $destFull)
        Add-Check 'Portable copy' 'PASS' ("{0} files ({1}) -> {2}" -f $copied, $modeLabel, $destFull)
    } catch {
        Add-Check 'Portable copy' 'WARN' ("failed: {0}" -f $_.Exception.Message)
    }
}

function Get-MissingWorkflowFiles {
    param([string]$Root)
    return @($workflowFiles | Where-Object { -not (Test-Path -LiteralPath (Join-Path $Root $_) -PathType Leaf) })
}

Write-Log "AI-Eval installer started. Script folder: $ScriptRoot"
Write-Log "Log file: $script:LogPath"

if ($FetchOnly) {
    $fetchResult = Get-AIEvalFilesFromGitHub -RepoUrl $RepoUrl -Branch $Branch -Destination $ScriptRoot -Overwrite:$true
    if ($fetchResult.Success) { Add-Check 'GitHub workflow fetch' 'PASS' ("copied={0} from {1}" -f $fetchResult.Copied, $fetchResult.Url) }
    else { Add-Check 'GitHub workflow fetch' 'FAIL' $fetchResult.Error }
    Write-Host ""
    Write-Host ("Summary: {0} passed, {1} failed, {2} warnings, {3} skipped" -f $script:Passed, $script:Failed, $script:Warned, $script:Skipped)
    if ($script:Failed -gt 0) { exit 1 }
    exit 0
}

if ($PortableOnly) {
    Publish-PortableCopy -Source $ScriptRoot -Destination $PortableRoot
    Write-Host ""
    Write-Host ("Summary: {0} passed, {1} failed, {2} warnings, {3} skipped" -f $script:Passed, $script:Failed, $script:Warned, $script:Skipped)
    if ($script:Failed -gt 0) { exit 1 }
    exit 0
}

# --- Pull missing workflow files from GitHub (small-payload portable install) ---
if (-not $NoGitHubFetch) {
    $missingWorkflow = Get-MissingWorkflowFiles -Root $ScriptRoot
    if ($missingWorkflow.Count -gt 0 -or $PullLatest) {
        if ($missingWorkflow.Count -gt 0) {
            Write-Log ("Missing {0} workflow file(s) in {1}; pulling from GitHub branch {2}..." -f $missingWorkflow.Count, $ScriptRoot, $Branch)
        } else {
            Write-Log ("-PullLatest set; refreshing workflow files from GitHub branch {0}..." -f $Branch)
        }
        $fetchResult = Get-AIEvalFilesFromGitHub -RepoUrl $RepoUrl -Branch $Branch -Destination $ScriptRoot -Overwrite:$PullLatest
        if ($fetchResult.Success) {
            $stillMissing = Get-MissingWorkflowFiles -Root $ScriptRoot
            if ($stillMissing.Count -eq 0) { Add-Check 'GitHub workflow fetch' 'PASS' ("copied={0}, skipped={1}" -f $fetchResult.Copied, $fetchResult.Skipped) }
            else { Add-Check 'GitHub workflow fetch' 'WARN' ("still missing: {0}" -f ($stillMissing -join ', ')) }
        } else {
            Add-Check 'GitHub workflow fetch' 'WARN' ("download failed: {0}" -f $fetchResult.Error)
        }
    } else {
        Add-Check 'GitHub workflow fetch' 'PASS' 'workflow files already present (use -PullLatest to refresh)'
    }
} else {
    Write-Log 'GitHub workflow fetch skipped (-NoGitHubFetch).'
}

$isAdmin = Test-IsAdmin
$skipAdminChecks = $false
if (-not $isAdmin) {
    if ($CheckOnly) {
        Add-Check 'Administrator' 'SKIP' 'not elevated; run install-ai-eval.bat as Administrator for full checks'
        $skipAdminChecks = $true
    } else {
        Add-Check 'Administrator' 'FAIL' 'Run install-ai-eval.bat (it self-elevates) or an Administrator PowerShell'
        Write-Host ""
        Write-Host ("Summary: {0} passed, {1} failed, {2} warnings, {3} skipped" -f $script:Passed, $script:Failed, $script:Warned, $script:Skipped)
        exit 1
    }
} else {
    Add-Check 'Administrator' 'PASS' 'elevated'
}

# --- OS / PowerShell ---
try {
    $os = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
    if ($os.Caption -match 'Windows 11') { Add-Check 'Windows 11' 'PASS' $os.Caption }
    elseif ($os.Caption -match 'Windows 10') { Add-Check 'Windows 11' 'WARN' ("found {0}; Windows 11 is the supported host" -f $os.Caption) }
    else { Add-Check 'Windows 11' 'WARN' ("found {0}; Windows 11 is expected" -f $os.Caption) }
} catch { Add-Check 'Windows 11' 'WARN' $_.Exception.Message }

if ($PSVersionTable.PSVersion -ge [version]'5.1') { Add-Check 'PowerShell 5.1+' 'PASS' ("version {0}" -f $PSVersionTable.PSVersion) }
else { Add-Check 'PowerShell 5.1+' 'FAIL' ("version {0}; upgrade PowerShell" -f $PSVersionTable.PSVersion) }

# --- Python 3.7+ ---
$python = Find-Python
if ($python) {
    Add-Check 'Python 3.7+' 'PASS' ("{0} ({1})" -f $python.Version, $python.Label)
} else {
    Add-Check 'Python 3.7+' 'FAIL' 'not found on PATH / py launcher'
    if (Confirm-InstallPermission -Dependency 'Python 3.7+' -Action 'winget install Python.Python.3.12') {
        $ok = Invoke-WingetInstall -Id 'Python.Python.3.12' -Label 'Python 3.12'
        $python = Find-Python
        if ($python) { Add-Check 'Python after install' 'PASS' $python.Version }
        elseif ($ok) { Add-Check 'Python after install' 'WARN' 'installed but not on PATH; reopen terminal/run installer again' }
        else { Add-Check 'Python after install' 'FAIL' 'installation failed; install Python 3 manually' }
    } else {
        Add-Check 'Python install permission' 'FAIL' 'declined or unavailable; install Python 3.7+ manually'
    }
}

# --- Hyper-V feature and module ---
$hyperVReady = $false
if ($skipAdminChecks) {
    Add-Check 'Hyper-V feature' 'SKIP' 'requires Administrator'
} else {
    $feature = $null
    try { $feature = Get-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V-All -ErrorAction Stop }
    catch { Add-Check 'Hyper-V feature' 'FAIL' ("could not read Windows optional feature: {0}" -f $_.Exception.Message) }
    if ($feature) {
        $state = [string]$feature.State
        if ($state -eq 'Enabled') {
            Add-Check 'Hyper-V feature' 'PASS' 'Microsoft-Hyper-V-All is Enabled'
            $hyperVReady = $true
        } elseif ($state -eq 'EnablePending') {
            Add-Check 'Hyper-V feature' 'WARN' 'EnablePending; reboot required'
            $script:RebootRequired = $true
        } else {
            Add-Check 'Hyper-V feature' 'FAIL' ("Microsoft-Hyper-V-All is {0}" -f $state)
            if (Confirm-InstallPermission -Dependency 'Hyper-V Windows feature' -Action 'Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V-All -NoRestart (requires reboot)') {
                try {
                    Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V-All -NoRestart -ErrorAction Stop | Out-Null
                    Add-Check 'Hyper-V feature after enable' 'WARN' 'enabled; reboot required before VMs can run'
                    $script:RebootRequired = $true
                } catch {
                    Add-Check 'Hyper-V feature after enable' 'FAIL' $_.Exception.Message
                }
            } else {
                Add-Check 'Hyper-V install permission' 'FAIL' 'declined or unavailable; Hyper-V is required for grade-vm-testing'
            }
        }
    }
}

if (-not $skipAdminChecks) {
    $hvModule = Get-Module -ListAvailable Hyper-V -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($hvModule) { Add-Check 'Hyper-V PowerShell module' 'PASS' ("version {0}" -f $hvModule.Version) }
    elseif ($script:RebootRequired) { Add-Check 'Hyper-V PowerShell module' 'WARN' 'pending reboot; re-run installer after reboot' }
    else { Add-Check 'Hyper-V PowerShell module' 'FAIL' 'module not available; enable Hyper-V and reboot' }
    if ($hvModule -and -not $script:RebootRequired) {
        try { Import-Module Hyper-V -ErrorAction Stop; $hyperVReady = $true } catch { $hyperVReady = $false; Add-Check 'Hyper-V module load' 'FAIL' $_.Exception.Message }
    }
}

# --- Hyper-V VMs and Default Switch ---
if ($skipAdminChecks) {
    Add-Check 'Hyper-V VMs' 'SKIP' 'requires Administrator'
    Add-Check 'Default Switch' 'SKIP' 'requires Administrator'
} elseif ($hyperVReady) {
    foreach ($vmName in @('Win11', 'Linux', 'GhostBSD')) {
        try {
            $vm = Get-VM -Name $vmName -ErrorAction Stop
            Add-Check ("VM {0}" -f $vmName) 'PASS' ("state={0}" -f $vm.State)
        } catch {
            Add-Check ("VM {0}" -f $vmName) 'FAIL' 'not found; create it per ai-vm-framework before grading'
        }
    }
    try {
        $sw = Get-VMSwitch -Name 'Default Switch' -ErrorAction Stop
        Add-Check 'Default Switch' 'PASS' $sw.Name
    } catch {
        Add-Check 'Default Switch' 'FAIL' 'not found; create/verify the Hyper-V Default Switch'
    }
} else {
    Add-Check 'Hyper-V VMs' 'FAIL' 'Hyper-V not ready'
    Add-Check 'Default Switch' 'FAIL' 'Hyper-V not ready'
}

# --- tar.exe ---
$tar = Get-Command tar.exe -ErrorAction SilentlyContinue | Select-Object -First 1
if ($tar) { Add-Check 'tar.exe' 'PASS' $tar.Source }
else { Add-Check 'tar.exe' 'FAIL' 'not found; required to build/extract payload.tgz (included in Windows 11)' }

# --- Git / Git Bash (optional) ---
$git = Get-Command git.exe, git -ErrorAction SilentlyContinue | Select-Object -First 1
if ($git) {
    Add-Check 'Git (optional)' 'PASS' $git.Source
} else {
    Add-Check 'Git (optional)' 'WARN' 'not found; verify-steps-1-5 POSIX sh -n check will be skipped'
    if (Confirm-InstallPermission -Dependency 'Git (optional)' -Action 'winget install Git.Git') {
        [void](Invoke-WingetInstall -Id 'Git.Git' -Label 'Git')
        $git = Get-Command git.exe, git -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($git) { Add-Check 'Git after install' 'PASS' $git.Source } else { Add-Check 'Git after install' 'WARN' 'not found after install; reopen terminal if needed' }
    }
}
$bash = @(
    'C:\Program Files\Git\bin\bash.exe',
    'C:\Program Files\Git\usr\bin\sh.exe'
) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if ($bash) { Add-Check 'Git Bash (optional verifier)' 'PASS' $bash }
else { Add-Check 'Git Bash (optional verifier)' 'WARN' 'not found; verify-steps-1-5 skips sh -n' }

# --- Ollama (optional for model helpers/benchmark runner) ---
$ollamaCmd = Get-Command ollama.exe, ollama -ErrorAction SilentlyContinue | Select-Object -First 1
$ollamaApi = $false
try {
    $resp = Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:11434/api/version' -TimeoutSec 2 -ErrorAction Stop
    if ($resp.StatusCode -eq 200) { $ollamaApi = $true }
} catch { }
if ($ollamaCmd -and $ollamaApi) { Add-Check 'Ollama local server (optional)' 'PASS' 'installed and answering on 127.0.0.1:11434' }
elseif ($ollamaCmd -and -not $ollamaApi) { Add-Check 'Ollama local server (optional)' 'WARN' 'installed but not answering on 127.0.0.1:11434; start Ollama' }
else {
    Add-Check 'Ollama local server (optional)' 'WARN' 'not found; needed only for benchmark/model helpers'
    if (Confirm-InstallPermission -Dependency 'Ollama (optional)' -Action 'winget install Ollama.Ollama') {
        [void](Invoke-WingetInstall -Id 'Ollama.Ollama' -Label 'Ollama')
        $ollamaCmd = Get-Command ollama.exe, ollama -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($ollamaCmd) { Add-Check 'Ollama after install' 'WARN' 'installed; start Ollama to answer on 127.0.0.1:11434' }
        else { Add-Check 'Ollama after install' 'WARN' 'not found after install; reopen terminal if needed' }
    }
}

# --- AI-Eval workflow files ---
$requiredFiles = @($workflowFiles) + @('install-ai-eval.ps1', 'install-ai-eval.bat')
$missingFiles = @($requiredFiles | Where-Object { -not (Test-Path -LiteralPath (Join-Path $ScriptRoot $_)) })
if ($missingFiles.Count -eq 0) { Add-Check 'AI-Eval workflow files' 'PASS' ("{0} required files present" -f $requiredFiles.Count) }
else { Add-Check 'AI-Eval workflow files' 'FAIL' ("missing: {0}" -f ($missingFiles -join ', ')) }

# Smoke-check Python scripts if Python is available.
if ($python) {
    try {
        $evalScript = Join-Path $ScriptRoot 'evaluate-results.py'
        if (Test-Path -LiteralPath $evalScript) {
            $helpArgs = @($python.Prefix) + @($evalScript, '--help')
            $helpOut = & $python.Exe @helpArgs 2>&1
            if ($LASTEXITCODE -eq 0) { Add-Check 'evaluate-results.py smoke' 'PASS' '--help exits 0' }
            else { Add-Check 'evaluate-results.py smoke' 'FAIL' ("--help exit {0}" -f $LASTEXITCODE) }
        }
        if (Test-Path -LiteralPath (Join-Path $ScriptRoot 'step-3-server.py')) {
            $syntaxCode = 'import ast,pathlib,sys; ast.parse(pathlib.Path(sys.argv[1]).read_text(encoding=''utf-8'')); print(''ok'')'
            $pyArgs = @($python.Prefix) + @('-c', $syntaxCode, (Join-Path $ScriptRoot 'step-3-server.py'))
            $pyOut = & $python.Exe @pyArgs 2>&1
            if ($LASTEXITCODE -eq 0) { Add-Check 'step-3-server.py syntax' 'PASS' 'valid Python' }
            else { Add-Check 'step-3-server.py syntax' 'FAIL' (($pyOut | ForEach-Object { [string]$_ }) -join ' ') }
        }
    } catch { Add-Check 'Python script smoke checks' 'FAIL' $_.Exception.Message }
}

# --- Disk check (informational) ---
try {
    $freeGB = [math]::Round((Get-PSDrive -Name C).Free / 1GB, 1)
    if ($freeGB -ge 5) { Add-Check 'C: free space' 'PASS' ("{0} GB free" -f $freeGB) }
    else { Add-Check 'C: free space' 'WARN' ("only {0} GB free; recommend >= 5 GB for staging/logs" -f $freeGB) }
} catch { }

# --- Portable copy ---
if (-not $CheckOnly) {
    Publish-PortableCopy -Source $ScriptRoot -Destination $PortableRoot
} else {
    Write-Log "Portable copy skipped because -CheckOnly was used."
}

Write-Host ""
Write-Host ("Summary: {0} passed, {1} failed, {2} warnings, {3} skipped" -f $script:Passed, $script:Failed, $script:Warned, $script:Skipped)
Write-Host ("Log: {0}" -f $script:LogPath)
if ($script:Failed -gt 0) {
    Write-Host "RESULT: required dependencies are missing or failed."
    exit 1
}
if ($script:RebootRequired) {
    Write-Host "RESULT: installation/change succeeded but a reboot is required before Hyper-V can run."
    exit 2
}
Write-Host "RESULT: AI-Eval dependencies are ready."
exit 0
