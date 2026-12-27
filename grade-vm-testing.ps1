#Requires -Version 5.1
<#
.SYNOPSIS
    Run the gforth/compiler deferred-answer tests inside the ai-vm-framework Hyper-V VMs.

.DESCRIPTION
    Implements 2026-12-26-gforth-compiler-vm-test-plan.md next to this script.

    For each VM (Win11, Linux, GhostBSD) using Step 6 HTTP bootstrap:
      1. verify the VM exists and is Off, create a pre-test checkpoint
         (default name pre-gforth-tests-20261226), and verify it;
      2. start step-3-server.py bound to the host Default Switch IP with a
         restricted temporary firewall rule, then start the VM, open VMConnect,
         and PAUSE for the owner to log into the guest;
      3. type only the short Step-4 bootstrap command into the guest terminal;
         the guest downloads the full payload (all pending cases) over HTTP,
         runs each test, and POSTs each result to http-server\incoming;
      4. host polls incoming, verifies and saves each result into the results
         tree/manifest as it arrives, then stops/restores the VM checkpoint;
      5. after every VM has finished and every result is verified, replace the
         deferred grades (pass=75/partial, fail=50/incorrect), remove resolved
         deferred lines from eval-skip.txt, and refresh reports/ranking/matrix.

    Model answers are untrusted. Only extracted artifact files are executed, only
    inside the disposable snapshotted VM and only inside the guest test folder.
    No model text is executed on the host. No credentials are stored in this script.
    No VM config, SSH, or guest IP/username is required for Run.

    Prerequisites for -Mode Run:
      * Run from an ELEVATED PowerShell so Hyper-V/firewall cmdlets work.
      * guest computers have working Default Switch networking after login.
      * -Mode DryRun validates catalog/staging; -Mode SelfTest validates local
        mechanics and grading replacement.

.PARAMETER Mode
    DryRun      - build/validate the catalog for untested/ungraded sources only;
                  no VM, no results writes.
    SelfTest    - isolated synthetic end-to-end test in a temporary local guest
                  (fake gforth), including grade replacement; no Hyper-V.
    Run         - actual Hyper-V + VMConnect login pause + HTTP short bootstrap
                  orchestration, result polling, grading update, workflow refresh.
    ApplyGrades - no VM: verify existing VM results for eligible runs and replace
                  their grades/refresh workflow (same post-run grading step).

.PARAMETER SkipLoginPrompt
    Do not pause for owner login in Run mode (only for unattended re-runs).

.PARAMETER SkipGradeUpdate
    In Run mode, do not replace eval-grades/refresh workflow even after all tests pass.

.PARAMETER SkipWorkflowRefresh
    In ApplyGrades mode (or when grading), skip eval-skip/report/ranking refresh.

.PARAMETER ResultsRoot
    Results worktree ai-results folder. Default C:\Users\dirt\projects\results\ai-results

.PARAMETER WorkRoot
    Host staging/logs/manifest working folder.
    Default: gforth-vm-testing-work next to this script.

.PARAMETER VmConfigPath
    Legacy option retained for compatibility. Run mode now uses built-in
    Win11/Linux/GhostBSD VM metadata and the Step-6 HTTP bootstrap pipeline.

.PARAMETER SnapshotName
    Pre-test checkpoint name. Default pre-gforth-tests-20261226.

.PARAMETER CommandTimeoutSec
    Per-artifact execution timeout inside the guest. Default 60.

.PARAMETER CompileTimeoutSec
    Timeout for c89/compiler-type tests. Default 300.

.PARAMETER KeepSnapshotOnSuccess
    Keep the temporary pre-test checkpoint after reverting (default is already to keep
    it for owner review; this switch is explicit documentation of that default).
#>
[CmdletBinding()]
param(
    [ValidateSet('DryRun', 'SelfTest', 'Run', 'ApplyGrades')]
    [string]$Mode = 'DryRun',
    [string]$PlanPath = '',
    [string]$ResultsRoot = 'C:\Users\dirt\projects\results\ai-results',
    [string]$WorkRoot = '',
    [string]$SnapshotName = 'pre-gforth-tests-20261226',
    [string]$VmConfigPath = '',
    [string]$ManifestPath = 'C:\Users\dirt\projects\results\ai-results\7940\gforth-vm-tests\index.csv',
    [string]$EvalRoot = 'C:\Users\dirt\projects\AI-Eval',
    [string]$TestsRoot = 'C:\Users\dirt\tests',
    [string]$PortableRoot = 'Z:\ai-test-scripts',
    [string]$HttpRoot = '',
    [int]$PollIntervalMs = 500,
    [int]$VmRunTimeoutSec = 7200,
    [int]$TypeDelayMs = 10,
    [int]$CommandTimeoutSec = 60,
    [int]$CompileTimeoutSec = 300,
    [int]$SshReadyTimeoutSec = 180,
    [string]$OnlySource = '',
    [int]$OnlyModelIndex = 0,
    [string]$OnlyVm = '',
    [int]$CaseLimit = 0,
    [switch]$KeepSnapshotOnSuccess,
    [switch]$SkipLoginPrompt,
    [switch]$SkipGradeUpdate,
    [switch]$SkipWorkflowRefresh
)

$ErrorActionPreference = 'Stop'
$ScriptRoot = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($PlanPath)) { $PlanPath = Join-Path $ScriptRoot '2026-12-26-gforth-compiler-vm-test-plan.md' }
if ([string]::IsNullOrWhiteSpace($WorkRoot)) { $WorkRoot = Join-Path $ScriptRoot 'gforth-vm-testing-work' }
if ([string]::IsNullOrWhiteSpace($VmConfigPath)) { $VmConfigPath = Join-Path $ScriptRoot 'grade-vm-testing.config.json' }
if ([string]::IsNullOrWhiteSpace($HttpRoot)) { $HttpRoot = Join-Path $ScriptRoot 'http-server' }
$script:LogFile = $null
$script:RunStamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$script:ManifestRows = New-Object System.Collections.Generic.List[object]

function Write-Log {
    param([string]$Message, [ValidateSet('INFO', 'WARN', 'ERROR')][string]$Level = 'INFO')
    $line = "[{0}] [{1}] {2}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $Level, $Message
    Write-Host $line
    if ($script:LogFile) {
        try { Add-Content -LiteralPath $script:LogFile -Value $line -Encoding UTF8 } catch { }
    }
}

function Get-Sha256Hex {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { return '' }
    return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

function Write-Utf8NoBom {
    param([string]$Path, [string]$Text, [switch]$Lf)
    if ($Lf) { $Text = $Text.Replace("`r`n", "`n") }
    $enc = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Path, $Text, $enc)
}

function Quote-WinArg {
    param([string]$Value)
    if ($null -eq $Value) { return '""' }
    if ($Value -match '[\s"]') { return '"' + ($Value -replace '"', '\"') + '"' }
    return $Value
}

function Invoke-NativeProcess {
    param(
        [string]$FilePath,
        [string[]]$ArgumentList,
        [int]$TimeoutSec = 120,
        [string]$WorkingDirectory = ''
    )
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $FilePath
    $psi.Arguments = (($ArgumentList | ForEach-Object { Quote-WinArg $_ }) -join ' ')
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true
    if ($WorkingDirectory) { $psi.WorkingDirectory = $WorkingDirectory }
    $p = New-Object System.Diagnostics.Process
    $p.StartInfo = $psi
    [void]$p.Start()
    $outTask = $p.StandardOutput.ReadToEndAsync()
    $errTask = $p.StandardError.ReadToEndAsync()
    $timedOut = $false
    if (-not $p.WaitForExit($TimeoutSec * 1000)) {
        try { $p.Kill() } catch { }
        $timedOut = $true
    }
    try { $p.WaitForExit(3000) | Out-Null } catch { }
    $stdout = ''
    $stderr = ''
    try { $stdout = $outTask.GetAwaiter().GetResult() } catch { }
    try { $stderr = $errTask.GetAwaiter().GetResult() } catch { }
    $code = 124
    if (-not $timedOut) { $code = $p.ExitCode }
    $p.Dispose()
    return [pscustomobject]@{ ExitCode = $code; StdOut = $stdout; StdErr = $stderr; TimedOut = $timedOut }
}

function Assert-Administrator {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $pr = New-Object Security.Principal.WindowsPrincipal($id)
    if (-not $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        throw 'Run mode requires an elevated PowerShell (Administrator).'
    }
}

# ---------------------------------------------------------------------------
# Source definitions and catalog/extraction
# ---------------------------------------------------------------------------

function Get-SourceDefinitions {
    return @(
        [pscustomobject]@{
            Key = 'f3be'; Machine = '5600'; Task = 'results'
            RunId = '20261208-005427844-f3be'
            Folder = '5600\results\ollama-run-20261208-005427844-f3be-outputs'
            AliasFolder = ''
            Prompt = 'make a C89 compiler in gforth using opencode as a harness and save all files in C:/Users/dirt/tests'
            PromptKnown = $true
            TaskType = 'c89'
            ExpectedFiles = 45
        },
        [pscustomobject]@{
            Key = 'cc0f'; Machine = '5600'; Task = 'results'
            RunId = '20261209-182927373-cc0f'
            Folder = '5600\results\ollama-run-20261209-182927373-cc0f-outputs'
            AliasFolder = ''
            Prompt = 'write a plan to make a 6502 emulator in gforth using opencode as a harness saving all files in C:\Users\dirt\tests'
            PromptKnown = $true
            TaskType = '6502'
            ExpectedFiles = 45
        },
        [pscustomobject]@{
            Key = '6502plan'; Machine = '5600'; Task = 'make-a-plan'
            RunId = '20261204-220215'
            Folder = '5600\make-a-plan\ollama-make-a-plan-to-build-a-6502-emulator-using-gforth-20261204-220215-outputs'
            AliasFolder = '6500\make-a-plan\ollama-make-a-plan-to-build-a-6502-emulator-using-gforth-20261204-220215-outputs'
            Prompt = 'make a plan to build a 6502 emulator using gforth'
            PromptKnown = $true
            WritePromptIfMissing = $true
            TaskType = '6502'
            ExpectedFiles = 46
        },
        [pscustomobject]@{
            Key = 'bfd3'; Machine = '5600'; Task = 'create-using-gforth'
            RunId = '20261207-081709470-bfd3'
            Folder = '5600\create-using-gforth\ollama-run-20261207-081709470-bfd3-outputs'
            AliasFolder = ''
            Prompt = '(prompt text not stored; prompt_chars=71, prompt SHA-256 prefix 06b36000528bf93b; responses interpret it as Fossil database script)'
            PromptKnown = $false
            WritePromptIfMissing = $false
            TaskType = 'fossil'
            ExpectedFiles = 45
        }
    )
}

function Test-RunNeedsVmGrading {
    param([string]$RunFolder)
    if (-not (Test-Path -LiteralPath $RunFolder -PathType Container)) {
        throw "Run folder not found: $RunFolder"
    }
    $gradePath = Join-Path $RunFolder 'eval-grades.csv'
    if (-not (Test-Path -LiteralPath $gradePath -PathType Leaf)) {
        return [pscustomobject]@{ Eligible = $true; Reason = 'no eval-grades.csv (untested/ungraded)' }
    }
    $rows = @()
    try { $rows = @(Import-Csv -LiteralPath $gradePath -Encoding UTF8) } catch { return [pscustomobject]@{ Eligible = $true; Reason = 'eval-grades.csv unreadable (treated as ungraded)' } }
    $scored = 0
    foreach ($row in $rows) {
        $verdict = ([string]$row.verdict).Trim().ToLowerInvariant()
        $score = ([string]$row.score).Trim()
        if ($verdict -in @('correct', 'partial', 'incorrect') -and $score -match '^\d+$') { $scored++ }
    }
    if ($scored -gt 0) {
        return [pscustomobject]@{ Eligible = $false; Reason = "already has $scored scored grade row(s)" }
    }
    return [pscustomobject]@{ Eligible = $true; Reason = 'existing eval-grades.csv is all ungradable/deferred' }
}

function Get-EligibleSources {
    param([string]$ResultsRoot, [string]$OnlySource = '')
    $defs = @(Get-SourceDefinitions)
    if (-not [string]::IsNullOrWhiteSpace($OnlySource)) {
        $defs = @($defs | Where-Object { $_.Key -eq $OnlySource })
        if ($defs.Count -eq 0) { throw "Requested -OnlySource '$OnlySource' is not defined." }
    }
    $out = New-Object System.Collections.Generic.List[object]
    foreach ($src in $defs) {
        $primary = Join-Path $ResultsRoot $src.Folder
        $check = Test-RunNeedsVmGrading -RunFolder $primary
        if (-not $check.Eligible) {
            Write-Log ("SKIP {0}: {1}" -f $src.Folder, $check.Reason)
            continue
        }
        if ($src.AliasFolder) {
            $alias = Join-Path $ResultsRoot $src.AliasFolder
            if (Test-Path -LiteralPath $alias -PathType Container) {
                $aliasCheck = Test-RunNeedsVmGrading -RunFolder $alias
                if (-not $aliasCheck.Eligible) {
                    Write-Log ("SKIP {0}: alias {1} {2}" -f $src.Folder, $src.AliasFolder, $aliasCheck.Reason)
                    continue
                }
            }
        }
        $out.Add($src)
    }
    return @($out.ToArray())
}

function Select-SourceSubset {
    param([object[]]$Sources, [string]$OnlySource)
    if ([string]::IsNullOrWhiteSpace($OnlySource)) { return @($Sources) }
    $sel = @($Sources | Where-Object { $_.Key -eq $OnlySource })
    if ($sel.Count -eq 0) { throw "Requested -OnlySource '$OnlySource' is not eligible or not defined." }
    return @($sel)
}

function Select-CaseSubset {
    param([object[]]$Cases, [int]$OnlyModelIndex, [int]$CaseLimit)
    $sel = @($Cases)
    if ($OnlyModelIndex -gt 0) {
        $sel = @($sel | Where-Object { $_.ModelIndex -eq $OnlyModelIndex })
        if ($sel.Count -eq 0) { throw "Requested -OnlyModelIndex $OnlyModelIndex was not found in the selected source." }
    }
    if ($CaseLimit -gt 0 -and $sel.Count -gt $CaseLimit) {
        $sel = @($sel | Select-Object -First $CaseLimit)
    }
    return @($sel)
}

function Select-VmSubset {
    param([object[]]$Vms, [string]$OnlyVm)
    if ([string]::IsNullOrWhiteSpace($OnlyVm) -or $OnlyVm -eq 'All') { return @($Vms) }
    $sel = @($Vms | Where-Object { $_.Name -eq $OnlyVm })
    if ($sel.Count -eq 0) { throw "Requested -OnlyVm '$OnlyVm' was not found in the VM config." }
    return @($sel)
}

function Get-DefaultVms {
    return @(
        [pscustomobject]@{
            Name = 'Win11'; GuestOs = 'windows'; Transport = 'ssh'; Host = '<win11-ip-or-host>'; SshUser = '<user>'; Port = 22
            GforthPath = 'C:\Program Files (x86)\gforth\gforth.exe'; TestRoot = 'C:/GforthVmTests'; SwitchName = 'Default Switch'
        },
        [pscustomobject]@{
            Name = 'Linux'; GuestOs = 'linux'; Transport = 'ssh'; Host = '<linux-ip-or-host>'; SshUser = '<user>'; Port = 22
            GforthPath = 'gforth'; TestRoot = '/home/<user>/gforth-vm-tests'; SwitchName = 'Default Switch'
        },
        [pscustomobject]@{
            Name = 'GhostBSD'; GuestOs = 'bsd'; Transport = 'ssh'; Host = '<ghostbsd-ip-or-host>'; SshUser = '<user>'; Port = 22
            GforthPath = '/usr/local/bin/gforth'; TestRoot = '/home/<user>/gforth-vm-tests'; SwitchName = 'Default Switch'
        }
    )
}

function Read-VmConfig {
    param([string]$Path, [string]$Mode)
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        if ($Mode -eq 'Run') {
            throw "VM config not found: $Path. Copy grade-vm-testing.config.example.json and fill Host/SshUser/TestRoot; set up key-based SSH first."
        }
        Write-Log "VM config not found at $Path; using placeholder VM metadata for $Mode."
        return (Get-DefaultVms)
    }
    $raw = Get-Content -LiteralPath $Path -Raw -Encoding UTF8
    $parsed = ConvertFrom-Json -InputObject $raw
    $vms = @($parsed)
    if (-not $vms -or $vms.Count -eq 0) { throw "VM config is empty or invalid: $Path" }
    foreach ($vm in $vms) {
        foreach ($p in 'Name', 'GuestOs', 'Host', 'SshUser', 'Port', 'GforthPath', 'TestRoot', 'Transport') {
            if ($null -eq $vm.PSObject.Properties[$p] -or [string]::IsNullOrWhiteSpace([string]$vm.$p)) {
                throw "VM config entry is missing '$p': $($vm | ConvertTo-Json -Compress)"
            }
        }
        if ($Mode -eq 'Run' -and ([string]$vm.Host -match '^<')) {
            throw "VM config contains placeholder Host/SshUser values: $($vm.Name). Fill real connection details first."
        }
    }
    return $vms
}

function Get-TaskTypeTimeout {
    param([string]$TaskType)
    if ($TaskType -eq 'c89') { return $CompileTimeoutSec }
    return $CommandTimeoutSec
}

function Get-ArtifactExtension {
    param([string]$Lang, [string]$HintName)
    $allowed = @('.fs', '.fth', '.forth', '.sh', '.ps1', '.bat', '.cmd', '.py', '.c', '.txt', '.md')
    if ($HintName) {
        $ext = [System.IO.Path]::GetExtension($HintName).ToLowerInvariant()
        if ($allowed -contains $ext) { return $ext }
    }
    $l = ($Lang -as [string]).Trim().ToLowerInvariant()
    switch -Regex ($l) {
        '^(forth|gforth|fth)$' { return '.fs' }
        '^(bash|sh|shell|console|zsh)$' { return '.sh' }
        '^(powershell|ps1|pwsh)$' { return '.ps1' }
        '^(bat|batch|cmd)$' { return '.bat' }
        '^(python|py)$' { return '.py' }
        '^c$' { return '.c' }
        default { return '.txt' }
    }
}

function Get-AnswerResponseText {
    param([string]$Raw)
    $t = $Raw -replace "`r`n", "`n"
    $marker = "--- response ---`n"
    $idx = $t.LastIndexOf($marker)
    if ($idx -ge 0) { return $t.Substring($idx + $marker.Length) }
    return $t
}

function Convert-AnswerPathToPlaceholder {
    param([string]$Text)
    $x = $Text
    $x = [regex]::Replace($x, '(?i)[A-Z]:[\\/]+Users[\\/]+dirt[\\/]+tests', '{{TEST_WORK}}')
    $x = [regex]::Replace($x, '(?i)/Users/dirt/tests', '{{TEST_WORK}}')
    $x = [regex]::Replace($x, '(?i)/mnt/[A-Za-z]/Users/dirt/tests', '{{TEST_WORK}}')
    return $x
}

function Get-FileHintForBlock {
    param([string]$PrefixText)
    $pat = '(?i)(?:save|write|create|store|put|named?|file)\s*(?:it\s*)?(?:as|to|in|named)?\s*[`"''*\s]*([A-Za-z0-9_./\\-]+\.(?:fs|fth|forth|sh|ps1|bat|cmd|py|c|md|txt))'
    $ms = [regex]::Matches($PrefixText, $pat)
    if ($ms.Count -eq 0) { return '' }
    return $ms[$ms.Count - 1].Groups[1].Value
}

function Expand-CaseStaging {
    param($Case, [string]$StagingRoot, [string]$FixturesRoot)
    $dir = Join-Path $StagingRoot $Case.CaseId
    if (Test-Path -LiteralPath $dir) { Remove-Item -LiteralPath $dir -Recurse -Force }
    New-Item -ItemType Directory -Path (Join-Path $dir 'artifacts') -Force | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $dir 'inputs') -Force | Out-Null

    $raw = Get-Content -LiteralPath $Case.SourceFile -Raw -Encoding UTF8
    $response = Get-AnswerResponseText $raw
    Write-Utf8NoBom -Path (Join-Path $dir 'answer.txt') -Text $response -Lf
    $responseHash = Get-Sha256Hex $Case.SourceFile

    $artifacts = New-Object System.Collections.Generic.List[object]
    $rx = [regex]'(?ms)^[ \t]*```(?<lang>[^\r\n]*)\r?\n(?<code>.*?)^[ \t]*```[ \t]*\r?$'
    $ms = $rx.Matches($response)
    $seq = 0
    $skippedBlocks = 0
    foreach ($m in $ms) {
        $seq++
        $lang = $m.Groups['lang'].Value.Trim()
        $code = $m.Groups['code'].Value
        if ($code.Length -gt 500000) { $skippedBlocks++; continue }
        if ([string]::IsNullOrWhiteSpace($code)) { $skippedBlocks++; continue }
        $prefixStart = [Math]::Max(0, $m.Index - 320)
        $prefixLen = $m.Index - $prefixStart
        $prefix = if ($prefixLen -gt 0) { $response.Substring($prefixStart, $prefixLen) } else { '' }
        $hint = Get-FileHintForBlock $prefix
        $ext = Get-ArtifactExtension -Lang $lang -HintName $hint
        if ($hint) {
            $leaf = Split-Path -Leaf ($hint -replace '\\', '/')
            $safeBase = [regex]::Replace($leaf, '[^A-Za-z0-9._-]', '_')
            if ($safeBase -match '^\.+' -or $safeBase -match '\.\.') { $safeBase = "artifact-$('{0:d2}' -f $seq)$ext" }
            if (-not ($safeBase -match '\.[A-Za-z0-9]+$')) { $safeBase += $ext }
        } else {
            $safeBase = "artifact-$('{0:d2}' -f $seq)$ext"
        }
        $safeBase = [regex]::Replace($safeBase, '[^A-Za-z0-9._-]', '_')
        $target = Join-Path (Join-Path $dir 'artifacts') $safeBase
        $suffix = 1
        while (Test-Path -LiteralPath $target) {
            $base = [System.IO.Path]::GetFileNameWithoutExtension($safeBase)
            $ex = [System.IO.Path]::GetExtension($safeBase)
            $safeBase = "$base-$suffix$ex"
            $target = Join-Path (Join-Path $dir 'artifacts') $safeBase
            $suffix++
        }
        $rewritten = Convert-AnswerPathToPlaceholder $code
        Write-Utf8NoBom -Path $target -Text $rewritten -Lf
        $artifacts.Add([ordered]@{ name = $safeBase; lang = $lang; bytes = (Get-Item -LiteralPath $target).Length; sha256 = (Get-Sha256Hex $target) })
    }
    # Copy fixed fixtures (same for every case; tiny).
    if (Test-Path -LiteralPath $FixturesRoot) {
        Copy-Item -Path (Join-Path $FixturesRoot '*') -Destination (Join-Path $dir 'inputs') -Recurse -Force -ErrorAction SilentlyContinue
    }
    $meta = [ordered]@{
        case_id = $Case.CaseId
        source_key = $Case.Key
        source_machine = $Case.Machine
        task = $Case.Task
        run_id = $Case.RunId
        model_file = $Case.ModelFile
        model_index = $Case.ModelIndex
        model = $Case.Model
        task_type = $Case.TaskType
        prompt = $Case.Prompt
        source_sha256 = $responseHash
        artifacts = $artifacts.ToArray()
        block_count = $ms.Count
        skipped_large_blocks = $skippedBlocks
    }
    Write-Utf8NoBom -Path (Join-Path $dir 'case.json') -Text ($meta | ConvertTo-Json -Depth 6) -Lf
    $Case.ResponseHash = $responseHash
    $Case.ArtifactCount = $artifacts.Count
    $Case.StagingDir = $dir
    return $Case
}

function New-CaseCatalog {
    param(
        [string]$ResultsRoot,
        [string]$StagingRoot,
        [string]$FixturesRoot,
        [string]$StageRunName = 'staging',
        [object[]]$SourcesOverride = $null
    )
    $sources = if ($null -ne $SourcesOverride) { @($SourcesOverride) } else { Get-SourceDefinitions }
    $stageDir = Join-Path $StagingRoot $StageRunName
    if (Test-Path -LiteralPath $stageDir) { Remove-Item -LiteralPath $stageDir -Recurse -Force }
    New-Item -ItemType Directory -Path $stageDir -Force | Out-Null
    $cases = New-Object System.Collections.Generic.List[object]
    foreach ($src in $sources) {
        $folder = Join-Path $ResultsRoot $src.Folder
        if (-not (Test-Path -LiteralPath $folder -PathType Container)) {
            throw "Source run folder not found: $folder"
        }
        $csvPath = Join-Path (Split-Path -Parent $folder) ((Split-Path -Leaf $folder) -replace '-outputs$', '.csv')
        $csvModels = @{}
        if (Test-Path -LiteralPath $csvPath -PathType Leaf) {
            try {
                foreach ($row in (Import-Csv -LiteralPath $csvPath -Encoding UTF8)) {
                    if ($row.run_index -and $row.model) { $csvModels[[int]$row.run_index] = [string]$row.model }
                }
            } catch { }
        }
        $files = @(Get-ChildItem -LiteralPath $folder -File -Filter '*.txt' | Where-Object { $_.Name -match '^(?<idx>\d+)-(?<tag>.+)\.txt$' })
        $ordered = @($files | Sort-Object { [int]([regex]::Match($_.Name, '^(\d+)-').Groups[1].Value) })
        Write-Log ("Source {0}: {1} model answer files in {2}" -f $src.Key, $ordered.Count, $src.Folder)
        foreach ($f in $ordered) {
            $mm = [regex]::Match($f.Name, '^(?<idx>\d+)-(?<tag>.+)\.txt$')
            $idx = [int]$mm.Groups['idx'].Value
            $tag = $mm.Groups['tag'].Value
            $safeTag = ([regex]::Replace($tag, '[^A-Za-z0-9._-]', '_'))
            if ($safeTag.Length -gt 48) { $safeTag = $safeTag.Substring(0, 48) }
            $caseId = '{0}-{1:d3}-{2}' -f $src.Key, $idx, $safeTag
            $model = if ($csvModels.ContainsKey($idx)) { $csvModels[$idx] } else { $tag -replace '_', ':' }
            $case = [pscustomobject]@{
                CaseId = $caseId; Key = $src.Key; Machine = $src.Machine; Task = $src.Task; RunId = $src.RunId
                TaskType = $src.TaskType; Prompt = $src.Prompt; ModelFile = $f.Name; ModelIndex = $idx; Model = $model
                SourceFile = $f.FullName; SourceFolder = $src.Folder; AliasFolder = $src.AliasFolder
                ResponseHash = ''; ArtifactCount = 0; StagingDir = ''
            }
            $case = Expand-CaseStaging -Case $case -StagingRoot $stageDir -FixturesRoot $FixturesRoot
            $cases.Add($case)
        }
    }
    return $cases
}

function Ensure-Fixtures {
    param([string]$FixturesRoot)
    $dirs = @('c89', '6502', 'fossil')
    foreach ($d in $dirs) { New-Item -ItemType Directory -Path (Join-Path $FixturesRoot $d) -Force | Out-Null }
    Write-Utf8NoBom -Path (Join-Path $FixturesRoot 'c89\return42.c') -Text @'
int main(void) { return 42; }
'@ -Lf
    Write-Utf8NoBom -Path (Join-Path $FixturesRoot 'c89\arith.c') -Text @'
int add(int a, int b) { return a + b; }
int main(void) { return add(17, 25) == 42 ? 0 : 1; }
'@ -Lf
    Write-Utf8NoBom -Path (Join-Path $FixturesRoot 'c89\loop.c') -Text @'
int main(void) { int s = 0; int i; for (i = 1; i <= 10; i++) s = s + i; return s == 55 ? 0 : 1; }
'@ -Lf
    Write-Utf8NoBom -Path (Join-Path $FixturesRoot '6502\smoke.md') -Text @'
6502 smoke fixture notes (grader reference only; not executed automatically)
- Minimal program idea: LDA #$01; STA $0200; BRK.
- Check emulator can load bytes, step/run, and report A/X/Y/SP/PC flags/memory.
'@ -Lf
    Write-Utf8NoBom -Path (Join-Path $FixturesRoot 'fossil\README.txt') -Text @'
Isolated workspace marker for the Fossil/create-using-gforth deferred run.
Any extracted script runs with its working directory inside the per-test work folder.
'@ -Lf
}

# ---------------------------------------------------------------------------
# Guest runner scripts (generated once into WorkRoot/runners)
# ---------------------------------------------------------------------------

function Get-PosixRunnerText {
    return @'
#!/bin/sh
# Generated per-test runner for POSIX guests (Linux, GhostBSD).
TEST_DIR="$1"; GF="$2"; LIMIT="$3"
if [ -z "$TEST_DIR" ] || [ -z "$GF" ] || [ -z "$LIMIT" ]; then
  echo "usage: run-test.sh TEST_DIR GF_TIMEOUT_LIMIT" >&2
  exit 90
fi
cd "$TEST_DIR/work" || exit 91
: > "$TEST_DIR/commands.tsv"
ran=0; failed=0; timedout=0; n=0
run_one() {
  kind="$1"; file="$2"; shift 2
  n=$((n+1))
  out="$TEST_DIR/cmd-$n.out"; err="$TEST_DIR/cmd-$n.err"
  if command -v timeout >/dev/null 2>&1; then
    timeout "$LIMIT" "$@" >"$out" 2>"$err"
    rc=$?
  else
    "$@" >"$out" 2>"$err" &
    pid=$!
    flag="$TEST_DIR/.timedout-$n"
    rm -f "$flag"
    ( sleep "$LIMIT"; if kill -0 "$pid" 2>/dev/null; then : > "$flag"; kill -TERM "$pid" 2>/dev/null; sleep 2; kill -KILL "$pid" 2>/dev/null; fi ) &
    wpid=$!
    wait "$pid"
    rc=$?
    kill "$wpid" 2>/dev/null
    wait "$wpid" 2>/dev/null
    if [ -f "$flag" ]; then rc=124; fi
  fi
  printf '%s\t%s\t%s\t%s\n' "$kind" "$file" "$rc" "$n" >> "$TEST_DIR/commands.tsv"
  ran=$((ran+1))
  if [ "$rc" -eq 124 ]; then timedout=$((timedout+1)); failed=$((failed+1)); elif [ "$rc" -ne 0 ]; then failed=$((failed+1)); fi
}
for f in "$TEST_DIR"/artifacts/*.fs "$TEST_DIR"/artifacts/*.fth "$TEST_DIR"/artifacts/*.forth; do
  [ -f "$f" ] || continue
  run_one gforth "$(basename "$f")" "$GF" "$f"
done
for f in "$TEST_DIR"/artifacts/*.sh; do
  [ -f "$f" ] || continue
  run_one sh "$(basename "$f")" sh "$f"
done
if command -v python3 >/dev/null 2>&1; then
  for f in "$TEST_DIR"/artifacts/*.py; do
    [ -f "$f" ] || continue
    run_one python "$(basename "$f")" python3 "$f"
  done
fi
total=$(find "$TEST_DIR/artifacts" -maxdepth 1 -type f 2>/dev/null | wc -l | tr -d ' ')
skipped=$((total - ran))
if [ "$ran" -eq 0 ]; then status="not_runnable"; elif [ "$timedout" -gt 0 ]; then status="timeout"; elif [ "$failed" -eq 0 ]; then status="pass"; elif [ "$failed" -lt "$ran" ]; then status="partial"; else status="fail"; fi
test_id=$(cat "$TEST_DIR/test-id.txt" 2>/dev/null | tr -d '\r\n')
vm_name=$(cat "$TEST_DIR/vm-name.txt" 2>/dev/null | tr -d '\r\n')
notes="ran=$ran skipped=$skipped failed=$failed timeouts=$timedout"
{
  printf '{\n'
  printf '  "test_id": "%s",\n' "$test_id"
  printf '  "vm": "%s",\n' "$vm_name"
  printf '  "status": "%s",\n' "$status"
  printf '  "commands": [\n'
  first=1
  while IFS=$(printf '\t') read -r kind file rc num; do
    [ -n "$kind" ] || continue
    if [ "$first" -eq 0 ]; then printf ',\n'; fi
    first=0
    printf '    {"kind": "%s", "artifact": "%s", "exit_code": %s, "stdout": "cmd-%s.out", "stderr": "cmd-%s.err"}' "$kind" "$file" "$rc" "$num" "$num"
  done < "$TEST_DIR/commands.tsv"
  printf '\n  ],\n'
  printf '  "checks": [],\n'
  printf '  "notes": "%s"\n' "$notes"
  printf '}\n'
} > "$TEST_DIR/result.json"
printf '%s\n' "$status" > "$TEST_DIR/status.txt"
printf 'DONE\n' > "$TEST_DIR/done"
echo "$status"
'@
}

function Get-WindowsRunnerText {
    return @'
param(
    [Parameter(Mandatory=$true)][string]$TestDir,
    [Parameter(Mandatory=$true)][string]$GforthPath,
    [Parameter(Mandatory=$true)][int]$TimeoutSec
)
$ErrorActionPreference = 'Continue'
$art = Join-Path $TestDir 'artifacts'
$work = Join-Path $TestDir 'work'
Set-Location -LiteralPath $work
$script:Commands = @()
$script:Ran = 0
$script:Failed = 0
$script:TimedOut = 0
$script:Seq = 0

function Invoke-Candidate {
    param([string]$Kind, [string]$Artifact, [string]$FileName, [string]$ArgLine)
    $script:Seq++
    $n = $script:Seq
    $out = Join-Path $TestDir ("cmd-$n.out")
    $err = Join-Path $TestDir ("cmd-$n.err")
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $FileName
    $psi.Arguments = $ArgLine
    $psi.WorkingDirectory = $work
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true
    $p = New-Object System.Diagnostics.Process
    $p.StartInfo = $psi
    [void]$p.Start()
    $ot = $p.StandardOutput.ReadToEndAsync()
    $et = $p.StandardError.ReadToEndAsync()
    $rc = 124
    try {
        if (-not $p.WaitForExit($TimeoutSec * 1000)) {
            try { & (Join-Path $env:SystemRoot 'System32\taskkill.exe') /PID $p.Id /T /F 2>$null | Out-Null } catch { }
            try { $p.Kill() } catch { }
            $script:TimedOut++
            $rc = 124
        } else {
            $rc = $p.ExitCode
        }
        try { [void]$p.WaitForExit(1500) } catch { }
        try { [IO.File]::WriteAllText($out, $ot.GetAwaiter().GetResult(), (New-Object System.Text.UTF8Encoding($false))) } catch { }
        try { [IO.File]::WriteAllText($err, $et.GetAwaiter().GetResult(), (New-Object System.Text.UTF8Encoding($false))) } catch { }
    } catch {
        $rc = 125
    } finally {
        try { $p.Dispose() } catch { }
    }
    $script:Ran++
    if ($rc -ne 0) { $script:Failed++ }
    $script:Commands += [ordered]@{ kind = $Kind; artifact = $Artifact; exit_code = $rc; stdout = "cmd-$n.out"; stderr = "cmd-$n.err" }
}

$files = @(Get-ChildItem -LiteralPath $art -File -ErrorAction SilentlyContinue | Sort-Object Name)
foreach ($f in $files) {
    $ext = $f.Extension.ToLowerInvariant()
    $q = '"' + ($f.FullName -replace '"', '\"') + '"'
    if ($ext -in '.fs', '.fth', '.forth') {
        if ($GforthPath -match '\.(cmd|bat)$') {
            Invoke-Candidate 'gforth' $f.Name (Join-Path $env:SystemRoot 'System32\cmd.exe') ('/d /s /c ""' + $GforthPath + '" ' + $q + '"')
        } else {
            Invoke-Candidate 'gforth' $f.Name $GforthPath $q
        }
    } elseif ($ext -eq '.ps1') {
        Invoke-Candidate 'powershell' $f.Name (Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe') ('-NoProfile -NonInteractive -ExecutionPolicy Bypass -File ' + $q)
    } elseif ($ext -eq '.py') {
        $py = Get-Command python.exe, python3.exe -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($py) { Invoke-Candidate 'python' $f.Name $py.Path $q }
    }
}
$skipped = $files.Count - $script:Ran
if ($script:Ran -eq 0) { $status = 'not_runnable' }
elseif ($script:TimedOut -gt 0) { $status = 'timeout' }
elseif ($script:Failed -eq 0) { $status = 'pass' }
elseif ($script:Failed -lt $script:Ran) { $status = 'partial' }
else { $status = 'fail' }
$testId = ([IO.File]::ReadAllText((Join-Path $TestDir 'test-id.txt'))).Trim()
$vmName = ([IO.File]::ReadAllText((Join-Path $TestDir 'vm-name.txt'))).Trim()
$res = [ordered]@{
    test_id = $testId
    vm = $vmName
    status = $status
    commands = $script:Commands
    checks = @()
    notes = "ran=$($script:Ran) skipped=$skipped failed=$($script:Failed) timeouts=$($script:TimedOut)"
}
$json = $res | ConvertTo-Json -Depth 8
[IO.File]::WriteAllText((Join-Path $TestDir 'result.json'), $json, (New-Object System.Text.UTF8Encoding($false)))
[IO.File]::WriteAllText((Join-Path $TestDir 'status.txt'), $status + "`n", (New-Object System.Text.UTF8Encoding($false)))
[IO.File]::WriteAllText((Join-Path $TestDir 'done'), "DONE`n", (New-Object System.Text.UTF8Encoding($false)))
Write-Output $status
'@
}

function Write-RunnerFiles {
    param([string]$WorkRoot)
    $runnerDir = Join-Path $WorkRoot 'runners'
    New-Item -ItemType Directory -Path $runnerDir -Force | Out-Null
    $posix = Join-Path $runnerDir 'run-test.sh'
    $win = Join-Path $runnerDir 'run-test.ps1'
    Write-Utf8NoBom -Path $posix -Text (Get-PosixRunnerText) -Lf
    Write-Utf8NoBom -Path $win -Text (Get-WindowsRunnerText)
    return @{ Posix = $posix; Windows = $win }
}

# ---------------------------------------------------------------------------
# Transport: SSH/SCP for Run; Local for SelfTest
# ---------------------------------------------------------------------------

function Get-SshCommandPath {
    $c = Get-Command ssh.exe -ErrorAction SilentlyContinue
    if (-not $c) { $c = Get-Command ssh -ErrorAction SilentlyContinue }
    if (-not $c) { throw 'ssh.exe not found on PATH' }
    return $c.Source
}
function Get-ScpCommandPath {
    $c = Get-Command scp.exe -ErrorAction SilentlyContinue
    if (-not $c) { $c = Get-Command scp -ErrorAction SilentlyContinue }
    if (-not $c) { throw 'scp.exe not found on PATH' }
    return $c.Source
}

function Invoke-SshCommand {
    param($Vm, [string]$RemoteCommand, [int]$TimeoutSec = 120)
    $ssh = Get-SshCommandPath
    $sshArgs = @('-o', 'BatchMode=yes', '-o', 'ConnectTimeout=15', '-p', [string]$Vm.Port)
    $target = ('{0}@{1}' -f $Vm.SshUser, $Vm.Host)
    $sshArgs += $target
    $sshArgs += $RemoteCommand
    Write-Log ("SSH {0}: {1}" -f $Vm.Name, ($RemoteCommand.Substring(0, [Math]::Min(140, $RemoteCommand.Length))))
    $r = Invoke-NativeProcess -FilePath $ssh -ArgumentList $sshArgs -TimeoutSec $TimeoutSec
    return $r
}

function Copy-UsingScp {
    param($Vm, [string]$Source, [string]$Destination, [switch]$Recurse, [int]$TimeoutSec = 180)
    $scp = Get-ScpCommandPath
    $scpArgs = @('-o', 'BatchMode=yes', '-o', 'ConnectTimeout=15', '-P', [string]$Vm.Port)
    if ($Recurse) { $scpArgs += '-r' }
    $scpArgs += $Source
    $scpArgs += $Destination
    Write-Log ("SCP {0}: {1} -> {2}" -f $Vm.Name, $Source, $Destination)
    $r = Invoke-NativeProcess -FilePath $scp -ArgumentList $scpArgs -TimeoutSec $TimeoutSec
    if ($r.ExitCode -ne 0) {
        throw "SCP failed ($($r.ExitCode)): $($r.StdErr.Trim())"
    }
}

function Invoke-GuestCommand {
    param($Vm, [string]$RemoteCommand, [int]$TimeoutSec = 120)
    if ($Vm.Transport -eq 'local') {
        # SelfTest: run a local PowerShell command directly in this host process.
        $out = & powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command $RemoteCommand 2>&1
        return [pscustomobject]@{ ExitCode = $LASTEXITCODE; StdOut = ($out -join "`n"); StdErr = ''; TimedOut = $false }
    }
    return Invoke-SshCommand -Vm $Vm -RemoteCommand $RemoteCommand -TimeoutSec $TimeoutSec
}

function Test-GuestSshReady {
    param($Vm, [int]$TimeoutSec = 180)
    if ($Vm.Transport -eq 'local') { return $true }
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    while ((Get-Date) -lt $deadline) {
        $r = Invoke-SshCommand -Vm $Vm -RemoteCommand 'echo READY' -TimeoutSec 20
        if ($r.ExitCode -eq 0 -and $r.StdOut -match 'READY') { return $true }
        Start-Sleep -Seconds 3
    }
    return $false
}

function ConvertTo-GuestPathString {
    param($Vm, [string]$Path)
    if ($Vm.GuestOs -eq 'windows') { return ($Path -replace '/', '\') }
    return $Path
}

function Invoke-CaseOnVm {
    param($Vm, $Case, [string]$WorkRoot, [string]$ResultsRoot, $Runners, $FixturesRoot, [string]$ManifestPath)
    $testId = '{0}-{1}' -f ($Vm.Name.ToLowerInvariant()), $Case.CaseId
    $sendRoot = Join-Path $WorkRoot ("send\{0}\{1}" -f $Vm.Name, $testId)
    if (Test-Path -LiteralPath $sendRoot) { Remove-Item -LiteralPath $sendRoot -Recurse -Force }
    New-Item -ItemType Directory -Path (Join-Path $sendRoot 'artifacts'), (Join-Path $sendRoot 'work'), (Join-Path $sendRoot 'inputs') -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $Case.StagingDir 'answer.txt') -Destination (Join-Path $sendRoot 'answer.txt') -Force
    Copy-Item -Path (Join-Path $Case.StagingDir 'artifacts\*') -Destination (Join-Path $sendRoot 'artifacts') -Recurse -Force -ErrorAction SilentlyContinue
    Copy-Item -Path (Join-Path $Case.StagingDir 'inputs\*') -Destination (Join-Path $sendRoot 'inputs') -Recurse -Force -ErrorAction SilentlyContinue
    Copy-Item -LiteralPath (Join-Path $Case.StagingDir 'case.json') -Destination (Join-Path $sendRoot 'case.json') -Force

    $guestTestRoot = if ($Vm.Transport -eq 'local') {
        Join-Path $Vm.LocalGuestRoot $testId
    } else {
        (($Vm.TestRoot.TrimEnd('/')) + '/' + $testId)
    }
    $guestWork = (($guestTestRoot.TrimEnd('/')) + '/work')
    if ($Vm.GuestOs -eq 'windows') { $guestWork = $guestWork -replace '/', '\' }
    $guestArtifacts = (($guestTestRoot.TrimEnd('/')) + '/artifacts')

    # Materialize placeholder paths in the uploaded artifacts for this guest.
    $sendArtifacts = Join-Path $sendRoot 'artifacts'
    foreach ($a in @(Get-ChildItem -LiteralPath $sendArtifacts -File -ErrorAction SilentlyContinue)) {
        $txt = [IO.File]::ReadAllText($a.FullName)
        if ($txt.Contains('{{TEST_WORK}}')) {
            $txt = $txt.Replace('{{TEST_WORK}}', $guestWork)
            Write-Utf8NoBom -Path $a.FullName -Text $txt -Lf
        }
    }
    Write-Utf8NoBom -Path (Join-Path $sendRoot 'test-id.txt') -Text $testId -Lf
    Write-Utf8NoBom -Path (Join-Path $sendRoot 'vm-name.txt') -Text $Vm.Name -Lf
    if ($Vm.GuestOs -eq 'windows') {
        Copy-Item -LiteralPath $Runners.Windows -Destination (Join-Path $sendRoot 'run-test.ps1') -Force
    } else {
        Copy-Item -LiteralPath $Runners.Posix -Destination (Join-Path $sendRoot 'run-test.sh') -Force
    }

    $timeout = Get-TaskTypeTimeout -TaskType $Case.TaskType
    $artifactCount = @(Get-ChildItem -LiteralPath (Join-Path $sendRoot 'artifacts') -File -ErrorAction SilentlyContinue).Count
    $guestRunTimeout = [Math]::Max(120, ($timeout * [Math]::Max(1, $artifactCount)) + 120)
    $started = Get-Date
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    $runnerExit = 124
    $runnerStdout = ''
    $runnerStderr = ''
    $uploadOk = $false
    $downloadOk = $false
    $infraError = ''

    if ($Vm.Transport -eq 'local') {
        $parent = Split-Path -Parent $guestTestRoot
        if (Test-Path -LiteralPath $guestTestRoot) { Remove-Item -LiteralPath $guestTestRoot -Recurse -Force }
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
        Copy-Item -LiteralPath $sendRoot -Destination $guestTestRoot -Recurse -Force
        $uploadOk = $true
    } else {
        $remoteParent = (Split-Path -Parent ($guestTestRoot -replace '/', '\'))
        $remoteParentPosix = if ($Vm.GuestOs -eq 'windows') { $Vm.TestRoot } else { $Vm.TestRoot }
        $guestEsc = $guestTestRoot.Replace("'", "''")
        $rootEsc = $Vm.TestRoot.TrimEnd('/').Replace("'", "''")
        $mk = if ($Vm.GuestOs -eq 'windows') { "powershell.exe -NoProfile -NonInteractive -Command `"New-Item -ItemType Directory -Force -Path '$rootEsc' | Out-Null; if (Test-Path -LiteralPath '$guestEsc') { Remove-Item -LiteralPath '$guestEsc' -Recurse -Force }`"" } else { "rm -rf '$($guestTestRoot.Replace("'", "'\''"))' && mkdir -p '$rootEsc'" }
        $mkR = Invoke-SshCommand -Vm $Vm -RemoteCommand $mk -TimeoutSec 30
        if ($mkR.ExitCode -ne 0) { throw "Cannot prepare guest test folder: $($mkR.StdErr.Trim())" }
        Copy-UsingScp -Vm $Vm -Source $sendRoot -Destination ("{0}@{1}:{2}" -f $Vm.SshUser, $Vm.Host, $guestTestRoot) -Recurse
        $uploadOk = $true
    }

    if ($uploadOk) {
        if ($Vm.GuestOs -eq 'windows') {
            $gfEsc = $Vm.GforthPath -replace "'", "''"
            $cmd = "powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File `"$($guestTestRoot -replace '/', '\')\run-test.ps1`" -TestDir `"$($guestTestRoot -replace '/', '\')`" -GforthPath '$gfEsc' -TimeoutSec $timeout"
            $r = Invoke-GuestCommand -Vm $Vm -RemoteCommand $cmd -TimeoutSec $guestRunTimeout
            $runnerExit = $r.ExitCode; $runnerStdout = $r.StdOut; $runnerStderr = $r.StdErr
        } else {
            $gfEsc = $Vm.GforthPath.Replace("'", "'\''")
            $cmd = "sh '$($guestTestRoot)/run-test.sh' '$($guestTestRoot)' '$gfEsc' '$timeout'"
            $r = Invoke-GuestCommand -Vm $Vm -RemoteCommand $cmd -TimeoutSec $guestRunTimeout
            $runnerExit = $r.ExitCode; $runnerStdout = $r.StdOut; $runnerStderr = $r.StdErr
        }
    }
    $sw.Stop()

    $hostResultDir = Join-Path $ResultsRoot ($Case.SourceFolder + '\vm-tests\' + $Vm.Name + '\' + $testId)
    $hostAliasDir = ''
    if ($Case.AliasFolder) { $hostAliasDir = Join-Path $ResultsRoot ($Case.AliasFolder + '\vm-tests\' + $Vm.Name + '\' + $testId) }
    if (Test-Path -LiteralPath $hostResultDir) { Remove-Item -LiteralPath $hostResultDir -Recurse -Force }
    New-Item -ItemType Directory -Path (Split-Path -Parent $hostResultDir) -Force | Out-Null

    if ($uploadOk) {
        if ($Vm.Transport -eq 'local') {
            if (Test-Path -LiteralPath $hostResultDir) { Remove-Item -LiteralPath $hostResultDir -Recurse -Force }
            Copy-Item -LiteralPath $guestTestRoot -Destination $hostResultDir -Recurse -Force
            $downloadOk = $true
        } else {
            $dlTemp = Join-Path $WorkRoot ("download\{0}\{1}" -f $Vm.Name, $testId)
            if (Test-Path -LiteralPath $dlTemp) { Remove-Item -LiteralPath $dlTemp -Recurse -Force }
            New-Item -ItemType Directory -Path (Split-Path -Parent $dlTemp) -Force | Out-Null
            try {
                Copy-UsingScp -Vm $Vm -Source ("{0}@{1}:{2}" -f $Vm.SshUser, $Vm.Host, $guestTestRoot) -Destination $dlTemp -Recurse
                Copy-Item -LiteralPath $dlTemp -Destination $hostResultDir -Recurse -Force
                $downloadOk = $true
            } catch {
                $downloadOk = $false
                $infraError = "Result download failed: $($_.Exception.Message)"
            }
        }
    } else {
        $infraError = 'Upload failed before test could run'
    }

    # If download failed, create a host-side failure record and stop before reverting.
    if (-not $downloadOk) {
        New-Item -ItemType Directory -Path $hostResultDir -Force | Out-Null
        $fallback = [ordered]@{
            test_id = $testId; vm = $Vm.Name; status = 'infra_error'; commands = @(); checks = @()
            notes = $infraError; runner_exit = $runnerExit; stdout = $runnerStdout; stderr = $runnerStderr
        }
        Write-Utf8NoBom -Path (Join-Path $hostResultDir 'result.json') -Text ($fallback | ConvertTo-Json -Depth 8) -Lf
        throw "Result copy failed for $testId; leaving VM running for recovery before any revert. $infraError"
    }

    # Enrich and rewrite final host result.json with source metadata.
    $hostResultFile = Join-Path $hostResultDir 'result.json'
    $guestResult = $null
    if (Test-Path -LiteralPath $hostResultFile) {
        try { $guestResult = Get-Content -LiteralPath $hostResultFile -Raw -Encoding UTF8 | ConvertFrom-Json } catch { $guestResult = $null }
    }
    $status = if ($guestResult -and $guestResult.status) { [string]$guestResult.status } else { 'infra_error' }
    $commands = @()
    if ($guestResult -and $guestResult.commands) { $commands = @($guestResult.commands) }
    $checks = @()
    if ($guestResult -and $guestResult.checks) { $checks = @($guestResult.checks) }
    $notes = if ($guestResult -and $guestResult.notes) { [string]$guestResult.notes } else { '' }
    if ($infraError) { $notes = ($notes + ' ' + $infraError).Trim() }
    if ($checks.Count -eq 0 -and $commands.Count -gt 0) {
        $derivedChecks = @()
        foreach ($c in $commands) {
            $code = [int]$c.exit_code
            $derivedChecks += [ordered]@{
                name = "$($c.kind) $($c.artifact)"
                expected = 'exit_code 0'
                actual = "exit_code $code"
                pass = ($code -eq 0)
            }
        }
        $checks = @($derivedChecks)
    }
    $final = [ordered]@{
        test_id = $testId; vm = $Vm.Name; guest_os = $Vm.GuestOs
        snapshot = $SnapshotName
        source_machine = $Case.Machine; task = $Case.Task; run_id = $Case.RunId
        model_file = $Case.ModelFile; model_index = $Case.ModelIndex; model = $Case.Model
        task_type = $Case.TaskType; prompt = $Case.Prompt
        source_file_sha256 = $Case.ResponseHash; artifact_count = $Case.ArtifactCount
        started_at = $started.ToString('o'); finished_at = (Get-Date).ToString('o')
        duration_s = [Math]::Round($sw.Elapsed.TotalSeconds, 3)
        status = $status; commands = $commands; checks = $checks; notes = $notes
        runner_exit = $runnerExit
        runner_stdout = $runnerStdout; runner_stderr = $runnerStderr
        artifacts = @(Get-ChildItem -LiteralPath (Join-Path $hostResultDir 'artifacts') -File -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
    }
    # Preserve guest result extra fields if present.
    Write-Utf8NoBom -Path $hostResultFile -Text ($final | ConvertTo-Json -Depth 10) -Lf
    $checksDoc = [ordered]@{ test_id = $testId; vm = $Vm.Name; status = $status; checks = $checks }
    Write-Utf8NoBom -Path (Join-Path $hostResultDir 'checks.json') -Text ($checksDoc | ConvertTo-Json -Depth 8) -Lf
    # Write a recursive SHA256 manifest for every file in the result folder (except itself).
    $hashes = @()
    $resultRootFull = (Resolve-Path -LiteralPath $hostResultDir).Path.TrimEnd('\', '/')
    $allFiles = @(Get-ChildItem -LiteralPath $hostResultDir -Recurse -File | Where-Object { $_.Name -ne 'sha256.txt' } | Sort-Object FullName)
    foreach ($f in $allFiles) {
        $rel = $f.FullName.Substring($resultRootFull.Length).TrimStart('\', '/') -replace '\\', '/'
        $hashes += ('{0}  {1}' -f (Get-Sha256Hex $f.FullName), $rel)
    }
    Write-Utf8NoBom -Path (Join-Path $hostResultDir 'sha256.txt') -Text (($hashes -join "`n") + "`n") -Lf

    if ($hostAliasDir) {
        if (Test-Path -LiteralPath $hostAliasDir) { Remove-Item -LiteralPath $hostAliasDir -Recurse -Force }
        New-Item -ItemType Directory -Path (Split-Path -Parent $hostAliasDir) -Force | Out-Null
        Copy-Item -LiteralPath $hostResultDir -Destination $hostAliasDir -Recurse -Force
    }

    $indexDir = Split-Path -Parent $ManifestPath
    New-Item -ItemType Directory -Path $indexDir -Force | Out-Null
    if (-not (Test-Path -LiteralPath $ManifestPath -PathType Leaf)) {
        Write-Utf8NoBom -Path $ManifestPath -Text "timestamp,vm,source_machine,task,run_id,model_file,model,test_id,status,result_path,result_sha256,snapshot,notes`n" -Lf
    }
    $row = [pscustomobject]@{
        timestamp = (Get-Date).ToString('o'); vm = $Vm.Name; source_machine = $Case.Machine; task = $Case.Task
        run_id = $Case.RunId; model_file = $Case.ModelFile; model = $Case.Model; test_id = $testId
        status = $status; result_path = $hostResultDir; result_sha256 = (Get-Sha256Hex $hostResultFile); snapshot = $SnapshotName
        notes = ($notes -replace '[,\r\n"]', ' ')
    }
    $row | Export-Csv -LiteralPath $ManifestPath -Append -NoTypeInformation -Encoding UTF8
    $script:ManifestRows.Add($row)
    return [pscustomobject]@{ TestId = $testId; Status = $status; ResultDir = $hostResultDir; ResultJson = $hostResultFile }
}

# ---------------------------------------------------------------------------
# Hyper-V snapshot / VM control (actual Run mode)
# ---------------------------------------------------------------------------

function Get-HyperVSnapshot {
    param([string]$VmName, [string]$Name)
    return @(Get-VMCheckpoint -VMName $VmName -ErrorAction Stop | Where-Object { $_.Name -eq $Name })
}

function New-PreTestSnapshot {
    param($Vm)
    if ($Vm.Transport -eq 'local') {
        Write-Log ("SELFTEST simulated snapshot {0} -> {1}" -f $Vm.Name, $SnapshotName)
        return
    }
    $state = (Get-VM -Name $Vm.Name).State
    if ([string]$state -ne 'Off') {
        throw "VM $($Vm.Name) is $state; all VMs must be Off before the pre-test snapshot. Stop it cleanly first."
    }
    $existingAll = @(Get-VMCheckpoint -VMName $Vm.Name -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
    Write-Log ("Existing checkpoints on {0}: {1}" -f $Vm.Name, (($existingAll -join ', ')))
    $existing = @(Get-HyperVSnapshot -VmName $Vm.Name -Name $SnapshotName)
    if ($existing.Count -gt 0) { throw "Checkpoint '$SnapshotName' already exists on $($Vm.Name); refusing to overwrite/delete it." }
    Write-Log ("Checkpoint-VM {0} -CheckpointName {1}" -f $Vm.Name, $SnapshotName)
    Checkpoint-VM -Name $Vm.Name -CheckpointName $SnapshotName
    $verified = @()
    for ($i = 0; $i -lt 20; $i++) {
        Start-Sleep -Seconds 1
        $verified = @(Get-HyperVSnapshot -VmName $Vm.Name -Name $SnapshotName)
        if ($verified.Count -ge 1) { break }
    }
    if ($verified.Count -lt 1) { throw "Checkpoint '$SnapshotName' was not found on $($Vm.Name) after creation." }
    Write-Log ("Snapshot verified: {0} {1} {2}" -f $Vm.Name, $SnapshotName, $verified[0].CreationTime)
}

function Restore-PreTestSnapshot {
    param($Vm)
    if ($Vm.Transport -eq 'local') {
        Write-Log ("SELFTEST simulated revert {0} -> {1}" -f $Vm.Name, $SnapshotName)
        return
    }
    Write-Log ("Restore-VMCheckpoint {0} -Name {1}" -f $Vm.Name, $SnapshotName)
    try { Stop-VM -Name $Vm.Name -TurnOff -Force -ErrorAction SilentlyContinue | Out-Null } catch { }
    Restore-VMCheckpoint -VMName $Vm.Name -Name $SnapshotName -Confirm:$false
    $vm2 = $null; $snap = @()
    for ($i = 0; $i -lt 20; $i++) {
        Start-Sleep -Seconds 1
        $vm2 = Get-VM -Name $Vm.Name
        $snap = @(Get-HyperVSnapshot -VmName $Vm.Name -Name $SnapshotName)
        if ([string]$vm2.State -eq 'Off' -and $snap.Count -ge 1) { break }
    }
    if ([string]$vm2.State -ne 'Off') { throw "VM $($Vm.Name) is $($vm2.State) after Restore-VMCheckpoint (expected Off)." }
    if ($snap.Count -lt 1) { throw "Snapshot '$SnapshotName' missing from $($Vm.Name) after restore." }
    Write-Log ("Reverted and verified: {0} State={1} snapshot={2}" -f $Vm.Name, $vm2.State, $SnapshotName)
}

function Initialize-VmNetworkForTests {
    param($Vm)
    $switchProp = $Vm.PSObject.Properties['SwitchName']
    $switch = if ($switchProp) { [string]$Vm.SwitchName } else { '' }
    if ([string]::IsNullOrWhiteSpace($switch)) {
        Write-Log ("{0}: no SwitchName configured; leaving guest networking unchanged." -f $Vm.Name)
        return
    }
    $adapters = @(Get-VMNetworkAdapter -VMName $Vm.Name -ErrorAction SilentlyContinue)
    if ($adapters.Count -eq 0) {
        Write-Log ("Add-VMNetworkAdapter {0} -Name Ethernet -SwitchName '{1}'" -f $Vm.Name, $switch)
        Add-VMNetworkAdapter -VMName $Vm.Name -Name Ethernet -SwitchName $switch | Out-Null
    } elseif (-not (@($adapters | Where-Object { [string]$_.SwitchName -eq $switch }).Count -gt 0)) {
        Write-Log ("Connect-VMNetworkAdapter {0} -SwitchName '{1}'" -f $Vm.Name, $switch)
        Connect-VMNetworkAdapter -VMName $Vm.Name -SwitchName $switch | Out-Null
    }
    Start-Sleep -Milliseconds 500
    foreach ($a in @(Get-VMNetworkAdapter -VMName $Vm.Name -ErrorAction SilentlyContinue)) {
        Write-Log ("  NIC {0}: {1} switch='{2}' status='{3}'" -f $Vm.Name, $a.Name, $a.SwitchName, $a.Status)
    }
}

function Open-VmConsoleWindow {
    param($Vm)
    if ($Vm.Transport -eq 'local') { return }
    $vmconnect = Join-Path $env:SystemRoot 'System32\vmconnect.exe'
    if (-not (Test-Path -LiteralPath $vmconnect -PathType Leaf)) {
        Write-Log ("VMConnect not found at {0}; connect manually if needed." -f $vmconnect) 'WARN'
        return
    }
    try {
        $taskName = "AIVM-VMConnect-$($Vm.Name)"
        $action = New-ScheduledTaskAction -Execute $vmconnect -Argument ("localhost {0}" -f $Vm.Name)
        $principal = New-ScheduledTaskPrincipal -UserId ("{0}\{1}" -f $env:USERDOMAIN, $env:USERNAME) -LogonType Interactive -RunLevel Highest
        $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
        Register-ScheduledTask -TaskName $taskName -Action $action -Principal $principal -Settings $settings -Force | Out-Null
        Start-ScheduledTask -TaskName $taskName
        Start-Sleep -Seconds 3
        Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue
        Write-Log ("Opened VMConnect window for {0} via interactive scheduled task." -f $Vm.Name)
    } catch {
        Write-Log ("Scheduled-task VMConnect failed ({0}); falling back to Start-Process." -f $_.Exception.Message) 'WARN'
        try { Start-Process -FilePath $vmconnect -ArgumentList @('localhost', $Vm.Name) | Out-Null } catch {
            Write-Log ("Could not open VMConnect automatically: {0}" -f $_.Exception.Message) 'WARN'
        }
    }
}

function Wait-ForVmLogin {
    param($Vm, [switch]$SkipPrompt, [int]$SshReadyTimeoutSec = 180)
    if ($SkipPrompt) {
        Write-Log ("Login prompt skipped for {0} (-SkipLoginPrompt)." -f $Vm.Name)
        return 'continue'
    }
    $target = "{0}@{1}:{2}" -f $Vm.SshUser, $Vm.Host, $Vm.Port
    Write-Host ""
    Write-Host "================ VM LOGIN PAUSE ================"
    Write-Host ("VM: {0}" -f $Vm.Name)
    Write-Host ("SSH target configured in script: {0}" -f $target)
    Write-Host ("Guest test root configured: {0}" -f $Vm.TestRoot)
    Write-Host "1. Use the VMConnect window to log into the guest."
    Write-Host "2. Confirm guest networking is up and SSH is running/reachable from this host."
    Write-Host "   (The script attached the configured Default Switch adapter if needed.)"
    Write-Host ("3. Leave the guest running. After you continue, the script waits up to {0}s for SSH." -f $SshReadyTimeoutSec)
    while ($true) {
        $answer = Read-Host ("Press Enter to start tests on {0}, or type 'abort' to stop" -f $Vm.Name)
        if ($null -eq $answer) { $answer = '' }
        $t = $answer.Trim().ToLowerInvariant()
        if ($t -eq '' -or $t -eq 'continue' -or $t -eq 'c') {
            Write-Log ("Owner confirmed login for {0}; continuing." -f $Vm.Name)
            return 'continue'
        }
        if ($t -eq 'abort' -or $t -eq 'a' -or $t -eq 'q' -or $t -eq 'quit') {
            Write-Log ("Owner aborted at login prompt for {0}." -f $Vm.Name) 'WARN'
            return 'abort'
        }
        Write-Host "Press Enter to continue, or type 'abort' to stop."
    }
}

# ---------------------------------------------------------------------------
# Step 6: VMConnect login + short HTTP bootstrap + result polling
# ---------------------------------------------------------------------------

$script:Step6FirewallRule = 'VM-Grading-HTTP-8765'

function Get-Step6Vms {
    return @(
        [pscustomobject]@{ Name = 'Win11'; GuestOs = 'windows'; GforthPath = 'C:\Program Files (x86)\gforth\gforth.exe'; TestRoot = 'C:/GforthVmTests'; SwitchName = 'Default Switch'; Transport = 'http' },
        [pscustomobject]@{ Name = 'Linux'; GuestOs = 'linux'; GforthPath = 'gforth'; TestRoot = '/tmp/gforth-vm-tests'; SwitchName = 'Default Switch'; Transport = 'http' },
        [pscustomobject]@{ Name = 'GhostBSD'; GuestOs = 'bsd'; GforthPath = '/usr/local/bin/gforth'; TestRoot = '/tmp/gforth-vm-tests'; SwitchName = 'Default Switch'; Transport = 'http' }
    )
}

function Get-Step6Network {
    $h = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop | Where-Object { $_.InterfaceAlias -like '*Default Switch*' -and $_.IPAddress -notlike '169.254.*' } | Select-Object -First 1
    if (-not $h) { throw 'Could not find host vEthernet (Default Switch) IPv4 address.' }
    $p = [int]$h.PrefixLength
    $m = [uint32]0
    if ($p -gt 0) { $m = [uint32]([uint64]4294967295 - ([uint64]4294967295 -shr $p)) }
    $b = [System.Net.IPAddress]::Parse($h.IPAddress).GetAddressBytes(); [array]::Reverse($b)
    $n = [BitConverter]::ToUInt32($b, 0) -band $m
    $nb = [BitConverter]::GetBytes([uint32]$n); [array]::Reverse($nb)
    $network = (New-Object System.Net.IPAddress(,$nb)).ToString()
    return [pscustomobject]@{ Ip = $h.IPAddress; Prefix = $p; Network = $network; Subnet = "$network/$p" }
}

function Get-Step6BootstrapCommand {
    param([string]$VMName, [string]$HostIp, [int]$Port = 8765)
    if ($VMName -eq 'Win11') { return "iex (iwr http://${HostIp}:${Port}/boot.ps1 -UseBasicParsing).Content" }
    if ($VMName -eq 'Linux') { return "(wget -qO- http://${HostIp}:${Port}/boot.sh || curl -fsS http://${HostIp}:${Port}/boot.sh) | sh" }
    return "fetch -q -o - http://${HostIp}:${Port}/boot.sh | sh"
}

function Wait-Step6Http {
    param([string]$Url, [int]$TimeoutSec = 10)
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    while ((Get-Date) -lt $deadline) {
        try { return Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 2 } catch { Start-Sleep -Milliseconds 300 }
    }
    return $null
}

function Start-Step6EndpointServer {
    param([string]$HostIp, [string]$Subnet, [int]$Port, [string]$Root, [string]$LogRoot)
    $existing = @(Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue)
    if ($existing.Count -gt 0) { throw "Port $Port is already in use. Stop any running step-2.bat/step-3.bat server first (step-3.bat stop)." }
    $serverPy = Join-Path $PSScriptRoot 'step-3-server.py'
    if (-not (Test-Path -LiteralPath $serverPy -PathType Leaf)) { throw "Missing endpoint server: $serverPy" }
    Remove-NetFirewallRule -DisplayName $script:Step6FirewallRule -ErrorAction SilentlyContinue
    New-NetFirewallRule -DisplayName $script:Step6FirewallRule -Direction Inbound -Protocol TCP -LocalPort $Port -LocalAddress $HostIp -RemoteAddress $Subnet -Action Allow | Out-Null
    $outLog = Join-Path $LogRoot 'step-3-server.out.log'
    $errLog = Join-Path $LogRoot 'step-3-server.err.log'
    if (Test-Path -LiteralPath $outLog) { Remove-Item -LiteralPath $outLog -Force }
    if (Test-Path -LiteralPath $errLog) { Remove-Item -LiteralPath $errLog -Force }
    $p = $null
    try {
        $p = Start-Process -FilePath python -ArgumentList @($serverPy, '--bind', $HostIp, '--port', [string]$Port, '--root', $Root) -PassThru -WindowStyle Hidden -RedirectStandardOutput $outLog -RedirectStandardError $errLog
        $h = Wait-Step6Http -Url ("http://${HostIp}:${Port}/health") -TimeoutSec 10
        if ($null -eq $h) { throw "Endpoint server did not become healthy on http://${HostIp}:${Port}/health. See $errLog" }
        Write-Log ("Step-6 endpoint server: http://{0}:{1}/ (PID={2}); firewall rule {3} limited to {4}" -f $HostIp, $Port, $p.Id, $script:Step6FirewallRule, $Subnet)
        return $p
    } catch {
        if ($p) { try { if (-not $p.HasExited) { Stop-Process -Id $p.Id -Force } } catch { } }
        try { Remove-NetFirewallRule -DisplayName $script:Step6FirewallRule -ErrorAction SilentlyContinue } catch { }
        throw
    }
}

function Stop-Step6EndpointServer {
    param($Proc)
    if ($Proc) {
        try { if (-not $Proc.HasExited) { Stop-Process -Id $Proc.Id -Force -ErrorAction SilentlyContinue } } catch { }
        try { $Proc.WaitForExit(3000) | Out-Null } catch { }
    }
    try { Remove-NetFirewallRule -DisplayName $script:Step6FirewallRule -ErrorAction SilentlyContinue } catch { }
    Write-Log 'Stopped Step-6 endpoint server / removed temporary firewall rule.'
}

function New-Step6FullPayload {
    param(
        [object[]]$Cases,
        [string]$HttpRoot,
        [string]$HostIp,
        [int]$Port = 8765,
        [int]$CommandTimeout = 60,
        [int]$CompileTimeout = 300
    )
    $baseUrl = "http://${HostIp}:${Port}"
    $payload = Join-Path $HttpRoot 'payload'
    if (Test-Path -LiteralPath $payload) { Remove-Item -LiteralPath $payload -Recurse -Force }
    New-Item -ItemType Directory -Path (Join-Path $payload 'cases') -Force | Out-Null
    $tsv = New-Object System.Text.StringBuilder
    $manifest = New-Object System.Collections.Generic.List[object]
    foreach ($c in $Cases) {
        $caseDir = Join-Path (Join-Path $payload 'cases') $c.CaseId
        New-Item -ItemType Directory -Path (Join-Path $caseDir 'artifacts'), (Join-Path $caseDir 'inputs'), (Join-Path $caseDir 'work') -Force | Out-Null
        $artSrc = Join-Path $c.StagingDir 'artifacts'
        $inpSrc = Join-Path $c.StagingDir 'inputs'
        if (Test-Path -LiteralPath $artSrc) { Copy-Item -Path (Join-Path $artSrc '*') -Destination (Join-Path $caseDir 'artifacts') -Recurse -Force -ErrorAction SilentlyContinue }
        if (Test-Path -LiteralPath $inpSrc) { Copy-Item -Path (Join-Path $inpSrc '*') -Destination (Join-Path $caseDir 'inputs') -Recurse -Force -ErrorAction SilentlyContinue }
        $timeout = if ($c.TaskType -eq 'c89') { $CompileTimeout } else { $CommandTimeout }
        [void]$tsv.Append("$($c.CaseId)`t$timeout`n")
        $manifest.Add([ordered]@{
            case_id = $c.CaseId; source_machine = $c.Machine; task = $c.Task; run_id = $c.RunId
            model_file = $c.ModelFile; model_index = $c.ModelIndex; model = $c.Model
            task_type = $c.TaskType; timeout_sec = $timeout
        })
    }
    Write-Utf8NoBom -Path (Join-Path $payload 'manifest.tsv') -Text $tsv.ToString() -Lf
    Write-Utf8NoBom -Path (Join-Path $payload 'manifest.json') -Text (($manifest.ToArray() | ConvertTo-Json -Depth 6) + "`n") -Lf

    $runPs = @'
param([Parameter(Mandatory=$true)][string]$Root)
$ErrorActionPreference='Continue'
$Base=$env:VM_TEST_BASE
$gf='C:\Program Files (x86)\gforth\gforth.exe'
$manifest=Get-Content -LiteralPath (Join-Path $Root 'manifest.tsv') -Encoding UTF8
foreach($line in $manifest){
  if(-not $line.Trim()){continue}
  $parts=$line -split "`t",2
  $caseId=$parts[0]; $timeout=[int]$parts[1]
  $caseDir=Join-Path (Join-Path $Root 'cases') $caseId
  $work=Join-Path $caseDir 'work'; New-Item -ItemType Directory -Force -Path $work | Out-Null
  Set-Location $work
  $n=0;$ran=0;$failed=0;$timedout=0;$cmdList=New-Object System.Collections.Generic.List[object]
  foreach($f in @(Get-ChildItem (Join-Path $caseDir 'artifacts') -File -ErrorAction SilentlyContinue | Sort-Object Name)){
    $ext=$f.Extension.ToLowerInvariant(); $exe=$null;$arg=$null;$kind='gforth'
    if($ext -in '.fs','.fth','.forth'){ $exe=$gf; $arg='"' + $f.FullName + '"' }
    elseif($ext -eq '.ps1'){ $kind='powershell'; $exe=(Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'); $arg='-NoProfile -NonInteractive -ExecutionPolicy Bypass -File "' + $f.FullName + '"' }
    elseif($ext -eq '.py'){ $py=Get-Command python.exe,python3.exe -ErrorAction SilentlyContinue | Select-Object -First 1; if($py){ $kind='python'; $exe=$py.Path; $arg='"' + $f.FullName + '"' } }
    if(-not $exe){ continue }
    $n++;$ran++
    $o=Join-Path $caseDir ("cmd-$n.out"); $e=Join-Path $caseDir ("cmd-$n.err")
    try {
      $psi=New-Object Diagnostics.ProcessStartInfo
      $psi.FileName=$exe; $psi.Arguments=$arg; $psi.UseShellExecute=$false
      $psi.RedirectStandardInput=$true; $psi.RedirectStandardOutput=$true; $psi.RedirectStandardError=$true; $psi.CreateNoWindow=$true
      $pr=New-Object Diagnostics.Process; $pr.StartInfo=$psi; [void]$pr.Start()
      try { $pr.StandardInput.Close() } catch {}
      $ot=$pr.StandardOutput.ReadToEndAsync(); $et=$pr.StandardError.ReadToEndAsync()
      if(-not $pr.WaitForExit($timeout*1000)){
        try{ & (Join-Path $env:SystemRoot 'System32\taskkill.exe') /PID $pr.Id /T /F 2>$null | Out-Null }catch{}
        try{ $pr.Kill() }catch{}
        try{ [void]$pr.WaitForExit(1500) }catch{}
        $timedout++;$failed++;$rc=124
      } else { $rc=$pr.ExitCode; if($rc -ne 0){$failed++} }
      try{ [IO.File]::WriteAllText($o,$ot.GetAwaiter().GetResult(),(New-Object Text.UTF8Encoding($false))) }catch{}
      try{ [IO.File]::WriteAllText($e,$et.GetAwaiter().GetResult(),(New-Object Text.UTF8Encoding($false))) }catch{}
    } catch { $rc=125; $failed++ }
    $cmdList.Add([ordered]@{kind=$kind;artifact=$f.Name;exit_code=$rc})
    Write-Host ("DEBUG_CMD {0} {1} exit={2}" -f $caseId,$f.Name,$rc)
  }
  if($ran -eq 0){$status='not_runnable'} elseif($timedout -gt 0){$status='timeout'} elseif($failed -eq 0){$status='pass'} elseif($failed -lt $ran){$status='partial'} else {$status='fail'}
  $res=[ordered]@{test_id=$caseId;os='windows';status=$status;ran=$ran;failed=$failed;timeouts=$timedout;commands=$cmdList.ToArray()}
  $json=$res | ConvertTo-Json -Depth 8
  [IO.File]::WriteAllText((Join-Path $caseDir 'result.json'),$json,(New-Object Text.UTF8Encoding($false)))
  Write-Host ("DEBUG_RESULT test_id=$caseId status=$status ran=$ran failed=$failed timeouts=$timedout")
  $uploaded=$false
  try {
    Invoke-WebRequest -UseBasicParsing -Method Post -Uri "$Base/result/$caseId" -ContentType 'application/json' -Body $json | Out-Null
    $uploaded=$true; Write-Host "DEBUG_UPLOAD $caseId ok POST"
  } catch { Write-Host ("DEBUG_UPLOAD $caseId POST failed: " + $_.Exception.Message) }
  if(-not $uploaded){
    try {
      $b=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($json)).TrimEnd('=').Replace('+','-').Replace('/','_')
      Invoke-WebRequest -UseBasicParsing -Uri ("$Base/result/$caseId?data=" + [Uri]::EscapeDataString($b)) | Out-Null
      $uploaded=$true; Write-Host "DEBUG_UPLOAD $caseId ok GET"
    } catch { Write-Host ("DEBUG_UPLOAD $caseId GET failed: " + $_.Exception.Message) }
  }
  if(-not $uploaded){ Write-Host "DEBUG_UPLOAD $caseId failed"; exit 2 }
}
Write-Host 'DEBUG_ALL_DONE'
'@
    Write-Utf8NoBom -Path (Join-Path $payload 'run-all.ps1') -Text $runPs

    $runSh = @'
#!/bin/sh
ROOT="$1"
if [ -z "$ROOT" ]; then ROOT="$(pwd)"; fi
BASE="${VM_TEST_BASE:-}"
case "$(uname -s)" in FreeBSD) GF="/usr/local/bin/gforth" ;; *) GF="gforth" ;; esac
# Make privilege-escalation prompts fail immediately instead of waiting for a password.
SHIM="$ROOT/shims"
mkdir -p "$SHIM"
for n in sudo su doas pkexec; do
  printf '%s\n' '#!/bin/sh' ': > "$(dirname "$0")/../.priv_used"' 'echo "sudo/su/doas/pkexec disabled during automated tests" >&2' 'exit 1' > "$SHIM/$n"
  chmod +x "$SHIM/$n"
done
PATH="$SHIM:$PATH"
export PATH
SUDO_ASKPASS=/bin/false
export SUDO_ASKPASS
while IFS=$(printf '\t') read -r CASE_ID TIMEOUT <&3; do
  [ -n "$CASE_ID" ] || continue
  CASE_DIR="$ROOT/cases/$CASE_ID"
  mkdir -p "$CASE_DIR/work"
  cd "$CASE_DIR/work" || exit 1
  n=0; ran=0; failed=0; timedout=0; commands=""
  run_one() {
    kind="$1"; file="$2"; shift 2
    n=$((n+1)); ran=$((ran+1))
    artifact=""
    for last in "$@"; do artifact="$last"; done
    rm -f "$ROOT/.priv_used"
    if [ -n "$artifact" ] && grep -Eiq '(^|[^A-Za-z0-9_])(sudo|su|doas|pkexec)([^A-Za-z0-9_]|$)' "$artifact" 2>/dev/null; then
      rc=126
      echo "privilege escalation disabled during automated tests: $(basename "$artifact") references sudo/su/doas/pkexec" >"$CASE_DIR/cmd-$n.err"
    elif command -v timeout >/dev/null 2>&1; then
      if command -v setsid >/dev/null 2>&1; then
        timeout "$TIMEOUT" setsid "$@" </dev/null >"$CASE_DIR/cmd-$n.out" 2>"$CASE_DIR/cmd-$n.err"; rc=$?
      else
        timeout "$TIMEOUT" "$@" </dev/null >"$CASE_DIR/cmd-$n.out" 2>"$CASE_DIR/cmd-$n.err"; rc=$?
      fi
    else
      if command -v setsid >/dev/null 2>&1; then
        setsid "$@" </dev/null >"$CASE_DIR/cmd-$n.out" 2>"$CASE_DIR/cmd-$n.err"; rc=$?
      else
        "$@" </dev/null >"$CASE_DIR/cmd-$n.out" 2>"$CASE_DIR/cmd-$n.err"; rc=$?
      fi
    fi
    if [ -f "$ROOT/.priv_used" ]; then
      if [ "$rc" -eq 0 ]; then rc=126; fi
      if ! grep -q 'privilege escalation disabled' "$CASE_DIR/cmd-$n.err" 2>/dev/null; then
        echo "privilege escalation disabled during automated tests: command invoked sudo/su/doas/pkexec" >>"$CASE_DIR/cmd-$n.err"
      fi
    fi
    echo "DEBUG_CMD $CASE_ID $file rc=$rc"
    if [ "$rc" -eq 124 ]; then timedout=$((timedout+1)); failed=$((failed+1)); elif [ "$rc" -ne 0 ]; then failed=$((failed+1)); fi
    if [ -n "$commands" ]; then commands="$commands,"; fi
    commands="$commands{\"kind\":\"$kind\",\"artifact\":\"$file\",\"exit_code\":$rc}"
  }
  for f in "$CASE_DIR"/artifacts/*.fs "$CASE_DIR"/artifacts/*.fth "$CASE_DIR"/artifacts/*.forth; do
    [ -f "$f" ] || continue
    run_one gforth "$(basename "$f")" "$GF" "$f"
  done
  for f in "$CASE_DIR"/artifacts/*.sh; do
    [ -f "$f" ] || continue
    run_one sh "$(basename "$f")" sh "$f"
  done
  if command -v python3 >/dev/null 2>&1; then
    for f in "$CASE_DIR"/artifacts/*.py; do
      [ -f "$f" ] || continue
      run_one python "$(basename "$f")" python3 "$f"
    done
  fi
  if [ "$ran" -eq 0 ]; then status="not_runnable"
  elif [ "$timedout" -gt 0 ]; then status="timeout"
  elif [ "$failed" -eq 0 ]; then status="pass"
  elif [ "$failed" -lt "$ran" ]; then status="partial"
  else status="fail"
  fi
  RESULT="{\"test_id\":\"$CASE_ID\",\"os\":\"posix\",\"status\":\"$status\",\"ran\":$ran,\"failed\":$failed,\"timeouts\":$timedout,\"commands\":[$commands]}"
  printf '%s\n' "$RESULT" > "$CASE_DIR/result.json"
  echo "DEBUG_RESULT test_id=$CASE_ID status=$status ran=$ran failed=$failed timeouts=$timedout"
  uploaded=0
  if command -v curl >/dev/null 2>&1; then
    if curl -fsS -X POST -H 'Content-Type: application/json' --data-binary @"$CASE_DIR/result.json" "$BASE/result/$CASE_ID" >/dev/null 2>&1; then
      echo "DEBUG_UPLOAD $CASE_ID ok POST"; uploaded=1
    fi
  fi
  if [ "$uploaded" -eq 0 ]; then
    B64=""
    if command -v base64 >/dev/null 2>&1; then
      B64="$(base64 "$CASE_DIR/result.json" | tr -d '\r\n' | tr '+/' '-_' | tr -d '=')"
    elif command -v openssl >/dev/null 2>&1; then
      B64="$(openssl base64 -A -in "$CASE_DIR/result.json" | tr '+/' '-_' | tr -d '=')"
    fi
    if [ -n "$B64" ]; then
      URL="$BASE/result/$CASE_ID?data=$B64"
      if command -v curl >/dev/null 2>&1 && curl -fsS "$URL" >/dev/null 2>&1; then echo "DEBUG_UPLOAD $CASE_ID ok GET"; uploaded=1
      elif command -v wget >/dev/null 2>&1 && wget -qO /dev/null "$URL"; then echo "DEBUG_UPLOAD $CASE_ID ok GET"; uploaded=1
      elif command -v fetch >/dev/null 2>&1 && fetch -q -o /dev/null "$URL"; then echo "DEBUG_UPLOAD $CASE_ID ok GET"; uploaded=1
      fi
    fi
  fi
  if [ "$uploaded" -eq 0 ]; then echo "DEBUG_UPLOAD $CASE_ID failed"; exit 2; fi
done 3< "$ROOT/manifest.tsv"
echo "DEBUG_ALL_DONE"
'@
    Write-Utf8NoBom -Path (Join-Path $payload 'run-all.sh') -Text $runSh -Lf

    $tar = (Get-Command tar.exe -ErrorAction Stop).Source
    $tgz = Join-Path $HttpRoot 'payload.tgz'
    if (Test-Path -LiteralPath $tgz) { Remove-Item -LiteralPath $tgz -Force }
    & $tar -czf $tgz -C $payload .
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $tgz)) { throw "tar failed creating $tgz" }

    $bootPs = @'
$ErrorActionPreference='Continue'
$Base='@@BASE@@'
$Work=Join-Path $env:TEMP 'gforth-vm-tests\full'
if(Test-Path -LiteralPath $Work){ Remove-Item -LiteralPath $Work -Recurse -Force -ErrorAction SilentlyContinue }
New-Item -ItemType Directory -Force -Path $Work | Out-Null
Write-Host "DEBUG_BOOT downloading $Base/payload.tgz"
$tgz=Join-Path $Work 'payload.tgz'
try { Invoke-WebRequest -UseBasicParsing -Uri "$Base/payload.tgz" -OutFile $tgz } catch { Write-Host ("DEBUG_ERROR download-failed: " + $_.Exception.Message); return }
& tar.exe -xzf $tgz -C $Work
if ($LASTEXITCODE -ne 0) { Write-Host 'DEBUG_ERROR extract-failed'; return }
$env:VM_TEST_BASE=$Base
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $Work 'run-all.ps1') $Work
'@
    Write-Utf8NoBom -Path (Join-Path $HttpRoot 'boot.ps1') -Text ($bootPs.Replace('@@BASE@@', $baseUrl))

    $bootSh = @'
#!/bin/sh
BASE='@@BASE@@'
export VM_TEST_BASE="$BASE"
WORK="/tmp/gforth-vm-tests/full"
rm -rf "$WORK"
mkdir -p "$WORK" || exit 1
echo "DEBUG_BOOT downloading $BASE/payload.tgz"
if command -v curl >/dev/null 2>&1; then
  curl -fsS -o "$WORK/payload.tgz" "$BASE/payload.tgz" || { echo "DEBUG_ERROR download-failed"; exit 1; }
elif command -v wget >/dev/null 2>&1; then
  wget -q -O "$WORK/payload.tgz" "$BASE/payload.tgz" || { echo "DEBUG_ERROR download-failed"; exit 1; }
elif command -v fetch >/dev/null 2>&1; then
  fetch -q -o "$WORK/payload.tgz" "$BASE/payload.tgz" || { echo "DEBUG_ERROR download-failed"; exit 1; }
else
  echo "DEBUG_ERROR no-downloader"; exit 1
fi
if ! tar -xzf "$WORK/payload.tgz" -C "$WORK"; then echo "DEBUG_ERROR extract-failed"; exit 1; fi
sh "$WORK/run-all.sh" "$WORK"
'@
    Write-Utf8NoBom -Path (Join-Path $HttpRoot 'boot.sh') -Text ($bootSh.Replace('@@BASE@@', $baseUrl)) -Lf
    Write-Log ("Built full Step-6 payload: {0} cases, {1} bytes" -f $Cases.Count, (Get-Item -LiteralPath $tgz).Length)
}

function Initialize-Step6ConsoleInput {
    Add-Type -AssemblyName System.Drawing
    if (-not ('VmDbg32' -as [type])) {
        Add-Type @"
using System;
using System.Runtime.InteropServices;
public class VmDbg32 {
    [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr hWnd, out RECT lpRect);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    [DllImport("user32.dll")] public static extern bool BringWindowToTop(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
    [DllImport("user32.dll")] public static extern bool SetCursorPos(int X, int Y);
    [DllImport("user32.dll")] public static extern void mouse_event(uint dwFlags, uint dx, uint dy, uint dwData, UIntPtr dwExtraInfo);
    [DllImport("user32.dll")] public static extern void keybd_event(byte bVk, byte bScan, uint dwFlags, UIntPtr dwExtraInfo);
    [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern short VkKeyScan(char ch);
}
"@
    }
}
function Get-Step6ConsoleWindow {
    param([string]$VMName)
    $all = @(Get-Process vmconnect -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 })
    if ($all.Count -eq 0) { throw "No VMConnect window found for $VMName." }
    $match = @($all | Where-Object { $_.MainWindowTitle -like "*$VMName*" })
    if ($match.Count -gt 0) { return $match[0] }
    return $all[0]
}
function Get-Step6ConsoleRect {
    param($Proc)
    $r = New-Object VmDbg32+RECT
    [void][VmDbg32]::GetWindowRect($Proc.MainWindowHandle, [ref]$r)
    return $r
}
function Focus-Step6Console {
    param($Proc)
    [void][VmDbg32]::ShowWindow($Proc.MainWindowHandle, 9)
    [void][VmDbg32]::BringWindowToTop($Proc.MainWindowHandle)
    [VmDbg32]::keybd_event(0x12, 0, 0, [UIntPtr]::Zero); [VmDbg32]::keybd_event(0x12, 0, 2, [UIntPtr]::Zero)
    [void][VmDbg32]::SetForegroundWindow($Proc.MainWindowHandle)
    Start-Sleep -Milliseconds 350
}
function Click-Step6ConsoleRel {
    param($Proc, [int]$X, [int]$Y)
    $r = Get-Step6ConsoleRect $Proc
    [void][VmDbg32]::SetCursorPos($r.Left + $X, $r.Top + $Y)
    Start-Sleep -Milliseconds 150
    [VmDbg32]::mouse_event(0x0002, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 40
    [VmDbg32]::mouse_event(0x0004, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 250
}
function Send-Step6Key {
    param([byte]$VK)
    [VmDbg32]::keybd_event($VK, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds ([Math]::Max(10, $TypeDelayMs))
    [VmDbg32]::keybd_event($VK, 0, 2, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds ([Math]::Max(10, $TypeDelayMs))
}
function Send-Step6Chord {
    param([string[]]$Mods, [byte]$VK)
    $codes = @()
    foreach ($m in $Mods) {
        switch ($m.ToLowerInvariant()) { 'ctrl' { $codes += 0xA2 } 'alt' { $codes += 0xA4 } 'shift' { $codes += 0xA0 } 'win' { $codes += 0x5B } }
    }
    foreach ($c in $codes) { [VmDbg32]::keybd_event([byte]$c, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds 30 }
    [VmDbg32]::keybd_event($VK, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds 40
    [VmDbg32]::keybd_event($VK, 0, 2, [UIntPtr]::Zero)
    [array]::Reverse($codes)
    foreach ($c in $codes) { [VmDbg32]::keybd_event([byte]$c, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds 30 }
}
function Type-Step6Text {
    param([string]$Text)
    foreach ($ch in $Text.ToCharArray()) {
        $v = [VmDbg32]::VkKeyScan($ch)
        if ($v -eq -1) { continue }
        $vk = [byte]($v -band 0xFF); $mods = ($v -shr 8) -band 0xFF; $shift = ($mods -band 1) -ne 0
        if ($shift) { [VmDbg32]::keybd_event(0xA0, 0, 0, [UIntPtr]::Zero) }
        [VmDbg32]::keybd_event($vk, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds $TypeDelayMs
        [VmDbg32]::keybd_event($vk, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds $TypeDelayMs
        if ($shift) { [VmDbg32]::keybd_event(0xA0, 0, 2, [UIntPtr]::Zero) }
        Start-Sleep -Milliseconds $TypeDelayMs
    }
}
function Save-Step6Screenshot {
    param($Proc, [string]$Path)
    $r = Get-Step6ConsoleRect $Proc
    $w = $r.Right - $r.Left; $h = $r.Bottom - $r.Top
    $bmp = New-Object System.Drawing.Bitmap $w, $h
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.CopyFromScreen($r.Left, $r.Top, 0, 0, (New-Object System.Drawing.Size $w, $h))
    $g.Dispose(); $bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
}
function Open-Step6VmConsole {
    param([string]$VMName)
    Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 700
    $taskName = "AIVM-VMConnect-$VMName"
    $action = New-ScheduledTaskAction -Execute (Join-Path $env:SystemRoot 'System32\vmconnect.exe') -Argument ("localhost {0}" -f $VMName)
    $principal = New-ScheduledTaskPrincipal -UserId ("{0}\{1}" -f $env:USERDOMAIN, $env:USERNAME) -LogonType Interactive -RunLevel Highest
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
    Register-ScheduledTask -TaskName $taskName -Action $action -Principal $principal -Settings $settings -Force | Out-Null
    $vc = @()
    for ($attempt = 1; $attempt -le 2; $attempt++) {
        Start-ScheduledTask -TaskName $taskName
        $started = Get-Date
        $kicked = $false
        $deadline = $started.AddSeconds(30)
        while ((Get-Date) -lt $deadline) {
            Start-Sleep -Milliseconds 500
            $procs = @(Get-Process vmconnect -ErrorAction SilentlyContinue)
            $vc = @($procs | Where-Object { $_.MainWindowHandle -ne 0 })
            if ($vc.Count -gt 0) { break }
            if (-not $kicked -and $procs.Count -eq 0 -and ((Get-Date) - $started).TotalSeconds -ge 8) {
                Start-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue
                $kicked = $true
            }
        }
        if ($vc.Count -gt 0) { break }
        Write-Log ("VMConnect window not ready for {0} (attempt {1}); retrying..." -f $VMName, $attempt) 'WARN'
        Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
    }
    $procsFinal = @(Get-Process vmconnect -ErrorAction SilentlyContinue)
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue
    if ($vc.Count -eq 0) {
        $diag = ($procsFinal | ForEach-Object { "PID=$($_.Id) handle=$($_.MainWindowHandle) title='$($_.MainWindowTitle)' responding=$($_.Responding)" }) -join '; '
        throw "VMConnect window did not appear for $VMName (processes: $($procsFinal.Count) $diag)."
    }
    Write-Log ("Opened VMConnect window for {0}: PID={1} Title='{2}'" -f $VMName, $vc[0].Id, $vc[0].MainWindowTitle)
}
function Wait-Step6VmLogin {
    param([string]$VMName, [string]$BootstrapText)
    if ($SkipLoginPrompt) {
        Write-Log ("Login prompt skipped for {0} (-SkipLoginPrompt)." -f $VMName)
        return $true
    }
    Write-Host ""
    Write-Host "================ VM LOGIN PAUSE ================"
    Write-Host ("Log into {0} in the VMConnect window." -f $VMName)
    Write-Host "When logged in at the desktop, return here and press Enter."
    Write-Host ("Short guest bootstrap command: {0}" -f $BootstrapText)
    while ($true) {
        $answer = Read-Host ("Press Enter to start HTTP tests on {0}, or type 'abort' to stop" -f $VMName)
        if ($null -eq $answer) { $answer = '' }
        $t = $answer.Trim().ToLowerInvariant()
        if ($t -eq '' -or $t -eq 'continue' -or $t -eq 'c') { return $true }
        if ($t -eq 'abort' -or $t -eq 'a' -or $t -eq 'q' -or $t -eq 'quit') { return $false }
        Write-Host "Press Enter to continue, or type 'abort' to stop."
    }
}
function Invoke-Step6ConsoleBootstrap {
    param([string]$VMName, [string]$GuestOs, [string]$BootstrapText, [string]$ScreensDir)
    $vc = Get-Step6ConsoleWindow -VMName $VMName
    Save-Step6Screenshot -Proc $vc -Path (Join-Path $ScreensDir ("{0}-00-logged-in.png" -f $VMName))
    Focus-Step6Console $vc
    if ($GuestOs -eq 'windows') {
        Click-Step6ConsoleRel -Proc $vc -X 600 -Y 170
        Send-Step6Key -VK 0x5B
        Start-Sleep -Milliseconds 900
        Type-Step6Text 'powershell'
        Start-Sleep -Milliseconds 1500
        Send-Step6Key -VK 0x0D
        Start-Sleep -Seconds 5
    } else {
        Click-Step6ConsoleRel -Proc $vc -X 500 -Y 500
        Send-Step6Chord -Mods @('ctrl', 'alt') -VK 0x54
        Start-Sleep -Seconds 3
        Click-Step6ConsoleRel -Proc $vc -X 500 -Y 400
    }
    Focus-Step6Console $vc
    Click-Step6ConsoleRel -Proc $vc -X 500 -Y 400
    Save-Step6Screenshot -Proc $vc -Path (Join-Path $ScreensDir ("{0}-01-terminal-ready.png" -f $VMName))
    Write-Log ("Typing short bootstrap command on {0}: {1}" -f $VMName, $BootstrapText)
    Type-Step6Text $BootstrapText
    Start-Sleep -Milliseconds 400
    Send-Step6Key -VK 0x0D
    Start-Sleep -Seconds 2
    $vc2 = Get-Step6ConsoleWindow -VMName $VMName
    Save-Step6Screenshot -Proc $vc2 -Path (Join-Path $ScreensDir ("{0}-02-command-started.png" -f $VMName))
}

function Save-Step6CaseResult {
    param($Case, $Vm, $GuestResult, [string]$IncomingPath, [string]$ResultsRoot, [string]$SnapshotName, [string]$ManifestPath)
    $vmTestId = '{0}-{1}' -f ($Vm.Name.ToLowerInvariant()), $Case.CaseId
    $destDir = Join-Path $ResultsRoot ($Case.SourceFolder + '\vm-tests\' + $Vm.Name + '\' + $vmTestId)
    if (Test-Path -LiteralPath $destDir) { Remove-Item -LiteralPath $destDir -Recurse -Force }
    New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    $cmdList = New-Object System.Collections.Generic.List[object]
    $checkList = New-Object System.Collections.Generic.List[object]
    foreach ($c in @($GuestResult.commands)) {
        if ($null -eq $c -or -not $c.artifact) { continue }
        $code = [int]$c.exit_code
        $cmdList.Add([ordered]@{ kind = [string]$c.kind; artifact = [string]$c.artifact; exit_code = $code })
        $checkList.Add([ordered]@{ name = "$($c.kind) $($c.artifact)"; expected = 'exit_code 0'; actual = "exit_code $code"; pass = ($code -eq 0) })
    }
    $status = if ($GuestResult.status) { [string]$GuestResult.status } else { 'fail' }
    $final = [ordered]@{
        test_id = $vmTestId; case_id = $Case.CaseId; vm = $Vm.Name; guest_os = $Vm.GuestOs
        snapshot = $SnapshotName; source_machine = $Case.Machine; task = $Case.Task; run_id = $Case.RunId
        model_file = $Case.ModelFile; model_index = $Case.ModelIndex; model = $Case.Model
        task_type = $Case.TaskType; prompt = $Case.Prompt; source_file_sha256 = $Case.ResponseHash
        artifact_count = $Case.ArtifactCount; finished_at = (Get-Date).ToString('o')
        status = $status; ran = $GuestResult.ran; failed = $GuestResult.failed; timeouts = $GuestResult.timeouts
        commands = $cmdList.ToArray(); checks = $checkList.ToArray(); notes = 'Step-6 HTTP bootstrap result upload'
    }
    $resultPath = Join-Path $destDir 'result.json'
    Write-Utf8NoBom -Path $resultPath -Text (($final | ConvertTo-Json -Depth 10) + "`n") -Lf
    $checksDoc = [ordered]@{ test_id = $vmTestId; vm = $Vm.Name; status = $status; checks = $checkList.ToArray() }
    Write-Utf8NoBom -Path (Join-Path $destDir 'checks.json') -Text (($checksDoc | ConvertTo-Json -Depth 8) + "`n") -Lf
    $hashes = @()
    $rootFull = (Resolve-Path -LiteralPath $destDir).Path.TrimEnd('\', '/')
    foreach ($f in @(Get-ChildItem -LiteralPath $destDir -Recurse -File | Sort-Object FullName)) {
        if ($f.Name -eq 'sha256.txt') { continue }
        $rel = $f.FullName.Substring($rootFull.Length).TrimStart('\', '/') -replace '\\', '/'
        $hashes += ('{0}  {1}' -f (Get-Sha256Hex $f.FullName), $rel)
    }
    Write-Utf8NoBom -Path (Join-Path $destDir 'sha256.txt') -Text (($hashes -join "`n") + "`n") -Lf
    if ($Case.AliasFolder) {
        $aliasDir = Join-Path $ResultsRoot ($Case.AliasFolder + '\vm-tests\' + $Vm.Name + '\' + $vmTestId)
        if (Test-Path -LiteralPath $aliasDir) { Remove-Item -LiteralPath $aliasDir -Recurse -Force }
        New-Item -ItemType Directory -Path (Split-Path -Parent $aliasDir) -Force | Out-Null
        Copy-Item -LiteralPath $destDir -Destination $aliasDir -Recurse -Force
    }
    $indexDir = Split-Path -Parent $ManifestPath
    New-Item -ItemType Directory -Path $indexDir -Force | Out-Null
    if (-not (Test-Path -LiteralPath $ManifestPath -PathType Leaf)) {
        Write-Utf8NoBom -Path $ManifestPath -Text "timestamp,vm,source_machine,task,run_id,model_file,model,test_id,status,result_path,result_sha256,snapshot,notes`n" -Lf
    }
    $row = [pscustomobject]@{
        timestamp = (Get-Date).ToString('o'); vm = $Vm.Name; source_machine = $Case.Machine; task = $Case.Task
        run_id = $Case.RunId; model_file = $Case.ModelFile; model = $Case.Model; test_id = $vmTestId
        status = $status; result_path = $destDir; result_sha256 = (Get-Sha256Hex $resultPath); snapshot = $SnapshotName
        notes = 'Step-6 HTTP bootstrap result upload'
    }
    $row | Export-Csv -LiteralPath $ManifestPath -Append -NoTypeInformation -Encoding UTF8
    return [pscustomobject]@{ TestId = $vmTestId; Status = $status; ResultDir = $destDir; ResultJson = $resultPath }
}

function Receive-Step6Results {
    param($Vm, [object[]]$PendingCases, [string]$ResultsRoot, [string]$SnapshotName, [string]$HttpRoot, [int]$TimeoutSec, [int]$PollMs, [string]$ManifestPath)
    $pending = @{}
    foreach ($c in $PendingCases) { $pending[$c.CaseId] = $c }
    $incoming = Join-Path $HttpRoot 'incoming'
    New-Item -ItemType Directory -Path $incoming -Force | Out-Null
    $total = $pending.Count
    $saved = 0
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    $lastReport = Get-Date
    while ($pending.Count -gt 0 -and (Get-Date) -lt $deadline) {
        foreach ($f in @(Get-ChildItem -LiteralPath $incoming -File -Filter '*.json' -ErrorAction SilentlyContinue)) {
            $parsed = $null
            try {
                $raw = Get-Content -LiteralPath $f.FullName -Raw -Encoding UTF8
                if (-not $raw.Trim()) { continue }
                $parsed = $raw | ConvertFrom-Json
            } catch { continue }
            $cid = [string]$parsed.test_id
            if (-not $cid -or -not $pending.ContainsKey($cid)) { continue }
            $case = $pending[$cid]
            try {
                $res = Save-Step6CaseResult -Case $case -Vm $Vm -GuestResult $parsed -IncomingPath $f.FullName -ResultsRoot $ResultsRoot -SnapshotName $SnapshotName -ManifestPath $ManifestPath
                $saved++
                $pending.Remove($cid)
                Remove-Item -LiteralPath $f.FullName -Force -ErrorAction SilentlyContinue
                Write-Log ("  [{0}/{1}] {2} -> {3} ({4})" -f $saved, $total, $case.CaseId, $Vm.Name, $res.Status)
            } catch {
                throw "Result save failed for $cid on $($Vm.Name): $($_.Exception.Message)"
            }
        }
        if ($pending.Count -gt 0) {
            if (((Get-Date) - $lastReport).TotalSeconds -ge 30) {
                Write-Log ("  {0}: saved {1}/{2}, remaining {3}, waiting for guest uploads..." -f $Vm.Name, $saved, $total, $pending.Count)
                $lastReport = Get-Date
            }
            Start-Sleep -Milliseconds $PollMs
        }
    }
    if ($pending.Count -gt 0) {
        throw ("Timed out waiting for guest result uploads on {0}: {1} missing ({2})" -f $Vm.Name, $pending.Count, (($pending.Keys | Sort-Object) -join ', '))
    }
}

function Write-TestSummaries {
    param([string]$ManifestPath, [string]$ResultsRoot)
    if (-not (Test-Path -LiteralPath $ManifestPath -PathType Leaf)) { return }
    $manifestRows = @(Import-Csv -LiteralPath $ManifestPath -Encoding UTF8)
    $summaryRows = New-Object System.Collections.Generic.List[object]
    foreach ($row in $manifestRows) {
        $checksTotal = 0; $checksPassed = 0; $duration = 0
        $rj = if ($row.result_path) { Join-Path $row.result_path 'result.json' } else { '' }
        if ($rj -and (Test-Path -LiteralPath $rj -PathType Leaf)) {
            try {
                $j = Get-Content -LiteralPath $rj -Raw -Encoding UTF8 | ConvertFrom-Json
                $checksTotal = @($j.checks).Count
                $checksPassed = @($j.checks | Where-Object { $_.pass -eq $true }).Count
                if ($null -ne $j.duration_s) { $duration = $j.duration_s }
            } catch { }
        }
        $summaryRows.Add([pscustomobject][ordered]@{
            run_id = $row.run_id
            model_file = $row.model_file
            model = $row.model
            vm = $row.vm
            status = $row.status
            checks_passed = $checksPassed
            checks_total = $checksTotal
            duration_s = $duration
            result_path = $row.result_path
        })
    }
    $summaryDir = Split-Path -Parent $ManifestPath
    New-Item -ItemType Directory -Path $summaryDir -Force | Out-Null
    $summaryPath = Join-Path $summaryDir 'summary.csv'
    if ($summaryRows.Count -gt 0) {
        $summaryRows | Export-Csv -LiteralPath $summaryPath -NoTypeInformation -Encoding UTF8
    } else {
        Write-Utf8NoBom -Path $summaryPath -Text "run_id,model_file,model,vm,status,checks_passed,checks_total,duration_s,result_path`n" -Lf
    }
    Write-Log ("Summary written: {0} ({1} rows)" -f $summaryPath, $summaryRows.Count)

    # Per deferred-run summaries plus alias copies where applicable.
    foreach ($src in Get-SourceDefinitions) {
        $srcPrefix = (Join-Path $ResultsRoot $src.Folder) + '\vm-tests\'
        $matched = @($summaryRows | Where-Object { $_.result_path -and $_.result_path.StartsWith($srcPrefix, [System.StringComparison]::OrdinalIgnoreCase) })
        if ($matched.Count -eq 0) { continue }
        $targets = @((Join-Path $ResultsRoot ($src.Folder + '\vm-tests\summary.csv')))
        if ($src.AliasFolder) { $targets += (Join-Path $ResultsRoot ($src.AliasFolder + '\vm-tests\summary.csv')) }
        foreach ($t in $targets) {
            New-Item -ItemType Directory -Path (Split-Path -Parent $t) -Force | Out-Null
            $matched | Export-Csv -LiteralPath $t -NoTypeInformation -Encoding UTF8
        }
    }
}

# ---------------------------------------------------------------------------
# Grading update (smoke pass = 75 / fail = 50)
# ---------------------------------------------------------------------------

function Get-NormalisedModelName {
    param([string]$Name)
    return (($Name -replace ':', '_') -replace '/', '_')
}

function ConvertTo-CsvField {
    param([string]$Value)
    if ($null -eq $Value) { return '' }
    if ($Value -match '[",\r\n]') { return '"' + ($Value -replace '"', '""') + '"' }
    return $Value
}

function Write-EvalGradesFile {
    param([string]$Path, [object[]]$Rows)
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.Append("model,score,verdict,reason`n")
    foreach ($row in $Rows) {
        $fields = @([string]$row.model, [string]$row.score, [string]$row.verdict, [string]$row.reason) | ForEach-Object { ConvertTo-CsvField $_ }
        [void]$sb.Append(($fields -join ',') + "`n")
    }
    $tmp = $Path + '.tmp'
    Write-Utf8NoBom -Path $tmp -Text $sb.ToString() -Lf
    Move-Item -LiteralPath $tmp -Destination $Path -Force
}

function Get-RunModelsForGrading {
    param([string]$Folder)
    $byKey = @{}
    $entries = New-Object System.Collections.Generic.List[object]
    $parent = Split-Path -Parent $Folder
    $leaf = Split-Path -Leaf $Folder
    $csvName = ($leaf -replace '-outputs$', '') + '.csv'
    $csvPath = Join-Path $parent $csvName
    if (-not (Test-Path -LiteralPath $csvPath -PathType Leaf)) {
        $runId = ($leaf -replace '-outputs$', '')
        $alt = Join-Path $parent ($runId + '.csv')
        if (Test-Path -LiteralPath $alt -PathType Leaf) { $csvPath = $alt }
    }
    if (Test-Path -LiteralPath $csvPath -PathType Leaf) {
        foreach ($row in @(Import-Csv -LiteralPath $csvPath -Encoding UTF8)) {
            $model = ([string]$row.model).Trim()
            if (-not $model) { continue }
            $key = Get-NormalisedModelName $model
            $idx = 0
            [void][int]::TryParse([string]$row.run_index, [ref]$idx)
            if ($byKey.ContainsKey($key)) {
                $entry = $byKey[$key]
                $entry.Model = $model
                $entry.Index = $idx
                $entry.Status = ([string]$row.status).Trim()
                $entry.Notes = ([string]$row.notes).Trim()
            } else {
                $entry = [pscustomobject]@{
                    Model = $model; Index = $idx; File = ''
                    Status = ([string]$row.status).Trim()
                    Notes = ([string]$row.notes).Trim()
                }
                $byKey[$key] = $entry
                $entries.Add($entry)
            }
        }
    }
    $rfiles = @(Get-ChildItem -LiteralPath $Folder -File -Filter '*.txt' | Where-Object { $_.Name.ToLowerInvariant() -ne 'prompt.txt' -and $_.Name -match '^\d+-(.+)$' })
    $ordered = @($rfiles | Sort-Object @{Expression = { [int]([regex]::Match($_.Name, '^(\d+)-').Groups[1].Value) } }, @{Expression = { $_.Name.ToLowerInvariant() } })
    foreach ($f in $ordered) {
        $mm = [regex]::Match($f.Name, '^(?<idx>\d+)-(?<tag>.+)\.txt$', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
        if (-not $mm.Success) { continue }
        $idx = [int]$mm.Groups['idx'].Value
        $tag = $mm.Groups['tag'].Value
        if ($byKey.ContainsKey($tag)) {
            $entry = $byKey[$tag]
        } else {
            $entry = [pscustomobject]@{
                Model = ($tag -replace '_', ':'); Index = $idx; File = ''
                Status = 'output only'; Notes = ''
            }
            $byKey[$tag] = $entry
            $entries.Add($entry)
        }
        $entry.File = $f.Name
    }
    return @($entries.ToArray() | Sort-Object @{Expression = { $_.Index } }, @{Expression = { $_.Model.ToLowerInvariant() } })
}

function Get-CaseResultDir {
    param($Case, [string]$VmName, [string]$ResultsRoot)
    $testId = '{0}-{1}' -f ($VmName.ToLowerInvariant()), $Case.CaseId
    return (Join-Path $ResultsRoot ($Case.SourceFolder + '\vm-tests\' + $VmName + '\' + $testId))
}

function Test-ResultFolderVerified {
    param([string]$ResultDir)
    $rj = Join-Path $ResultDir 'result.json'
    $sh = Join-Path $ResultDir 'sha256.txt'
    if (-not (Test-Path -LiteralPath $rj -PathType Leaf) -or -not (Test-Path -LiteralPath $sh -PathType Leaf)) { return $false }
    try {
        $j = Get-Content -LiteralPath $rj -Raw -Encoding UTF8 | ConvertFrom-Json
        if (-not $j.status -or [string]$j.status -eq 'infra_error') { return $false }
    } catch { return $false }
    $line = @(Get-Content -LiteralPath $sh -Encoding UTF8 | Where-Object { $_ -match '^\s*([0-9a-fA-F]{64})\s+result\.json\s*$' } | Select-Object -First 1)
    if ($line.Count -eq 0) { return $false }
    $expected = ([regex]::Match($line[0], '([0-9a-fA-F]{64})').Groups[1].Value).ToLowerInvariant()
    $actual = (Get-Sha256Hex $rj)
    return ($expected -eq $actual)
}

function Update-VmGrades {
    param(
        [string]$ResultsRoot,
        [object[]]$Sources,
        [object[]]$Cases,
        [string[]]$VmNames
    )
    if (-not $VmNames -or @($VmNames).Count -eq 0) { throw 'Cannot update VM grades: no VM names.' }
    if (-not $Sources -or @($Sources).Count -eq 0) { return @() }

    # Verify every case/VM result exists and its result.json hash matches sha256.txt.
    $problems = New-Object System.Collections.Generic.List[string]
    foreach ($c in $Cases) {
        foreach ($vmName in $VmNames) {
            $dir = Get-CaseResultDir -Case $c -VmName $vmName -ResultsRoot $ResultsRoot
            if (-not (Test-ResultFolderVerified -ResultDir $dir)) { $problems.Add("$($c.CaseId) @ ${vmName}: missing or unverified result") }
        }
    }
    if ($problems.Count -gt 0) {
        $sample = ($problems | Select-Object -First 8) -join '; '
        throw ("Cannot update grades: {0} test result(s) are missing/unverified. {1}" -f $problems.Count, $sample)
    }

    $updated = New-Object System.Collections.Generic.List[string]
    foreach ($src in $Sources) {
        $folder = Join-Path $ResultsRoot $src.Folder
        $models = @(Get-RunModelsForGrading -Folder $folder)
        if ($models.Count -eq 0) { throw "No model rows found for $($src.Folder)" }
        $caseByFile = @{}
        foreach ($c in @($Cases | Where-Object { $_.Key -eq $src.Key })) {
            $caseByFile[$c.ModelFile.ToLowerInvariant()] = $c
        }
        $gradeRows = New-Object System.Collections.Generic.List[object]
        $passCount = 0; $failCount = 0
        foreach ($m in $models) {
            if ($m.File) {
                $key = $m.File.ToLowerInvariant()
                if (-not $caseByFile.ContainsKey($key)) { throw "No staged case for $($src.Folder)\$($m.File)" }
                $case = $caseByFile[$key]
                $statuses = @(); $passAll = $true
                foreach ($vmName in $VmNames) {
                    $dir = Get-CaseResultDir -Case $case -VmName $vmName -ResultsRoot $ResultsRoot
                    $j = Get-Content -LiteralPath (Join-Path $dir 'result.json') -Raw -Encoding UTF8 | ConvertFrom-Json
                    $st = [string]$j.status
                    $statuses += ("{0}={1}" -f $vmName, $st)
                    if ($st -ne 'pass') { $passAll = $false }
                }
                if ($passAll) {
                    $score = 75; $verdict = 'partial'; $passCount++
                    $reason = "VM smoke test PASS (exit 0) on $($VmNames -join ', '); file $($m.File)"
                } else {
                    $score = 50; $verdict = 'incorrect'; $failCount++
                    $reason = "VM smoke test FAIL ($($statuses -join ', ')); file $($m.File)"
                }
            } else {
                $score = 50; $verdict = 'incorrect'; $failCount++
                $st = if ($m.Status) { $m.Status } else { 'missing output' }
                $reason = "VM smoke test FAIL: no model answer output (status: $st)"
            }
            $gradeRows.Add([pscustomobject][ordered]@{
                model = $m.Model; score = [string]$score; verdict = $verdict; reason = $reason
            })
        }

        $targets = @($folder)
        if ($src.AliasFolder) {
            $alias = Join-Path $ResultsRoot $src.AliasFolder
            if (Test-Path -LiteralPath $alias -PathType Container) { $targets += $alias }
        }
        foreach ($target in $targets) {
            $vmTests = Join-Path $target 'vm-tests'
            New-Item -ItemType Directory -Path $vmTests -Force | Out-Null
            $gradePath = Join-Path $target 'eval-grades.csv'
            $backup = Join-Path $vmTests 'eval-grades.before-vm.csv'
            if ((Test-Path -LiteralPath $gradePath -PathType Leaf) -and -not (Test-Path -LiteralPath $backup -PathType Leaf)) {
                Copy-Item -LiteralPath $gradePath -Destination $backup -Force
            }
            Write-EvalGradesFile -Path $gradePath -Rows $gradeRows.ToArray()
            $promptFlag = $src.PSObject.Properties['WritePromptIfMissing']
            if ($promptFlag -and $src.WritePromptIfMissing -and -not (Test-Path -LiteralPath (Join-Path $target 'prompt.txt') -PathType Leaf)) {
                Write-Utf8NoBom -Path (Join-Path $target 'prompt.txt') -Text (($src.Prompt).Trim() + "`n") -Lf
                Write-Log ("Wrote missing prompt.txt from recorded prompt metadata: {0}" -f (Join-Path $target 'prompt.txt'))
            }
            Write-Log ("Updated {0}: {1} rows ({2} pass=75, {3} fail=50)" -f (Join-Path $target 'eval-grades.csv'), $gradeRows.Count, $passCount, $failCount)
            $updated.Add($target)
        }
    }
    return @($updated.ToArray())
}

function Remove-ResolvedSkipPatterns {
    param([string]$EvalRoot, [object[]]$Sources)
    $skipPath = Join-Path $EvalRoot 'eval-skip.txt'
    if (-not (Test-Path -LiteralPath $skipPath -PathType Leaf)) { return @() }
    $haystacks = New-Object System.Collections.Generic.List[string]
    foreach ($src in $Sources) {
        $haystacks.Add(([string]$src.Folder).ToLowerInvariant())
        if ($src.AliasFolder) { $haystacks.Add(([string]$src.AliasFolder).ToLowerInvariant()) }
        if ($src.Prompt) { $haystacks.Add(([string]$src.Prompt).ToLowerInvariant()) }
    }
    $lines = @(Get-Content -LiteralPath $skipPath -Encoding UTF8)
    $kept = New-Object System.Collections.Generic.List[string]
    $removed = New-Object System.Collections.Generic.List[string]
    foreach ($line in $lines) {
        $trim = $line.Trim()
        if (-not $trim -or $trim.StartsWith('#')) { $kept.Add($line); continue }
        $pat = $trim.ToLowerInvariant()
        $hit = $false
        foreach ($h in $haystacks) {
            if ($h.Contains($pat)) { $hit = $true; break }
        }
        if ($hit) { $removed.Add($trim) } else { $kept.Add($line) }
    }
    if ($removed.Count -gt 0) {
        Write-Utf8NoBom -Path $skipPath -Text (($kept.ToArray() -join "`n") + "`n") -Lf
        Write-Log ("Removed resolved deferred patterns from eval-skip.txt: {0}" -f ($removed.ToArray() -join ', '))
    }
    return @($removed.ToArray())
}

function Get-PythonExe {
    $cmd = Get-Command python.exe, python, python3.exe, python3, py.exe -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $cmd) { throw 'Python executable not found on PATH (needed for report/ranking refresh).' }
    return $cmd.Source
}

function Invoke-WorkflowRefresh {
    param(
        [string]$ResultsRoot,
        [object[]]$UpdatedRunFolders,
        [object[]]$Sources,
        [string]$EvalRoot,
        [string]$TestsRoot,
        [string]$PortableRoot
    )
    [void](Remove-ResolvedSkipPatterns -EvalRoot $EvalRoot -Sources $Sources)
    $py = Get-PythonExe
    $evalScript = Join-Path $EvalRoot 'evaluate-results.py'
    if (-not (Test-Path -LiteralPath $evalScript -PathType Leaf)) { throw "evaluate-results.py not found: $evalScript" }
    foreach ($folder in @($UpdatedRunFolders)) {
        $args = @($evalScript, '--root', $ResultsRoot, '--run', $folder, '--check', '--report')
        Write-Log ("evaluate-results --check --report: {0}" -f $folder)
        $r = Invoke-NativeProcess -FilePath $py -ArgumentList $args -TimeoutSec 180
        if ($r.StdOut.Trim()) { Write-Log ("  " + (($r.StdOut.Trim() -split "`r?`n") -join ' | ')) }
        if ($r.ExitCode -ne 0) { throw ("evaluate-results failed ({0}) for {1}: {2}" -f $r.ExitCode, $folder, $r.StdErr.Trim()) }
    }
    $updateGrades = Join-Path $TestsRoot 'update-grades.py'
    $updateTest = Join-Path $TestsRoot 'update-test.py'
    if (-not (Test-Path -LiteralPath $updateGrades -PathType Leaf)) { throw "update-grades.py not found: $updateGrades" }
    if (-not (Test-Path -LiteralPath $updateTest -PathType Leaf)) { throw "update-test.py not found: $updateTest" }
    Write-Log 'Running update-grades.py'
    $rg = Invoke-NativeProcess -FilePath $py -ArgumentList @($updateGrades, '--root', $ResultsRoot) -TimeoutSec 300
    if ($rg.StdOut.Trim()) { Write-Log ("  " + (($rg.StdOut.Trim() -split "`r?`n") -join ' | ')) }
    if ($rg.ExitCode -ne 0) { throw ("update-grades failed ({0}): {1}" -f $rg.ExitCode, $rg.StdErr.Trim()) }
    $canonicalGrading = Join-Path (Split-Path -Parent $ResultsRoot) 'grading.txt'
    $testsGrading = Join-Path $TestsRoot 'grading.txt'
    if ((Test-Path -LiteralPath $canonicalGrading -PathType Leaf) -and (Test-Path -LiteralPath $TestsRoot -PathType Container)) {
        Copy-Item -LiteralPath $canonicalGrading -Destination $testsGrading -Force
    }
    Write-Log 'Running update-test.py'
    $matrixOut = Join-Path $TestsRoot 'catalogs\tested-matrix.csv'
    $rt = Invoke-NativeProcess -FilePath $py -ArgumentList @($updateTest, '--root', $ResultsRoot, '--out', $matrixOut) -TimeoutSec 300
    if ($rt.StdOut.Trim()) { Write-Log ("  " + (($rt.StdOut.Trim() -split "`r?`n") -join ' | ')) }
    if ($rt.ExitCode -ne 0) { throw ("update-test failed ({0}): {1}" -f $rt.ExitCode, $rt.StdErr.Trim()) }
    if (Test-Path -LiteralPath $PortableRoot -PathType Container) {
        $portableMatrix = Join-Path $PortableRoot 'catalogs\tested-matrix.csv'
        if (Test-Path -LiteralPath (Split-Path -Parent $portableMatrix) -PathType Container) {
            Copy-Item -LiteralPath $matrixOut -Destination $portableMatrix -Force
            Write-Log ("Copied tested-matrix.csv to {0}" -f $portableMatrix)
        }
    }
}

# ---------------------------------------------------------------------------
# Modes
# ---------------------------------------------------------------------------

function Invoke-DryRun {
    param([string]$ResultsRoot, [string]$WorkRoot, [string]$SnapshotName, [string]$VmConfigPath)
    Ensure-Fixtures -FixturesRoot (Join-Path $WorkRoot 'fixtures')
    $runners = Write-RunnerFiles -WorkRoot $WorkRoot
    # Syntax check generated PowerShell runner.
    $parseErrors = $null
    [void][System.Management.Automation.Language.Parser]::ParseFile($runners.Windows, [ref]$null, [ref]$parseErrors)
    if ($parseErrors -and $parseErrors.Count -gt 0) { throw "Generated Windows runner has syntax errors: $($parseErrors[0].Message)" }
    $sources = @(Select-SourceSubset -Sources @(Get-EligibleSources -ResultsRoot $ResultsRoot -OnlySource $OnlySource) -OnlySource $OnlySource)
    if ($sources.Count -eq 0) {
        Write-Log 'DryRun: no untested/ungraded source runs are eligible; nothing to test.'
        return 0
    }
    $cases = @(New-CaseCatalog -ResultsRoot $ResultsRoot -StagingRoot (Join-Path $WorkRoot 'staging') -FixturesRoot (Join-Path $WorkRoot 'fixtures') -SourcesOverride $sources)
    $cases = @(Select-CaseSubset -Cases $cases -OnlyModelIndex $OnlyModelIndex -CaseLimit $CaseLimit)
    $byKey = @{}
    foreach ($c in $cases) {
        if (-not $byKey.ContainsKey($c.Key)) { $byKey[$c.Key] = 0 }
        $byKey[$c.Key]++
    }
    Write-Log ("DryRun catalog: {0} unique cases from {1} eligible sources" -f $cases.Count, $sources.Count)
    foreach ($s in $sources) {
        $n = if ($byKey.ContainsKey($s.Key)) { $byKey[$s.Key] } else { 0 }
        Write-Log ("  {0,-8} expected={1} actual={2} artifacts_with_code={3}" -f $s.Key, $s.ExpectedFiles, $n, (@($cases | Where-Object { $_.Key -eq $s.Key -and $_.ArtifactCount -gt 0 }).Count))
    }
    $vms = @(Select-VmSubset -Vms @(Get-Step6Vms) -OnlyVm $OnlyVm)
    foreach ($vm in $vms) {
        Write-Log ("  VM {0,-9} os={1} gforth='{2}' testroot='{3}' transport={4} snapshot='{5}'" -f $vm.Name, $vm.GuestOs, $vm.GforthPath, $vm.TestRoot, $vm.Transport, $SnapshotName)
    }
    $total = ($cases.Count * $vms.Count)
    Write-Log ("DryRun planned executions: {0} cases x {1} VMs = {2} test folders (duplicate make-a-plan 6500 aliases reuse results)" -f $cases.Count, $vms.Count, $total)
    Write-Log ("DryRun result destination: {0}\<source-run-folder>\vm-tests\<vm>\<test-id> (not written)" -f $ResultsRoot)
    return $cases.Count
}

function Invoke-SelfTest {
    param([string]$WorkRoot, [string]$SnapshotName)
    $testRoot = Join-Path $WorkRoot 'selftest'
    if (Test-Path -LiteralPath $testRoot) { Remove-Item -LiteralPath $testRoot -Recurse -Force }
    $results = Join-Path $testRoot 'results'
    $guest = Join-Path $testRoot 'guest'
    $work = Join-Path $testRoot 'work'
    New-Item -ItemType Directory -Path $results, $guest, $work -Force | Out-Null
    Ensure-Fixtures -FixturesRoot (Join-Path $work 'fixtures')
    $runners = Write-RunnerFiles -WorkRoot $work
    # Synthetic source with three answers: one forth artifact (pass via fake gforth),
    # one PowerShell artifact (pass via powershell) and one plain plan (not_runnable).
    $srcRun = Join-Path $results '5600\results\ollama-run-selftest-f3be-outputs'
    New-Item -ItemType Directory -Path $srcRun -Force | Out-Null
    $fakeGforth = Join-Path $testRoot 'fake-gforth.cmd'
    Write-Utf8NoBom -Path $fakeGforth -Text "@echo off`r`necho fake-gforth %*`r`nexit /b 0`r`n"
    Write-Utf8NoBom -Path (Join-Path $srcRun '1-test-alpha.txt') -Text @'
--- response ---
Here is a test program.
```forth
: sq dup * ;
5 sq . cr
bye
```
'@
    Write-Utf8NoBom -Path (Join-Path $srcRun '2-test-beta.txt') -Text @'
--- response ---
```powershell
Write-Output "hello"
```
'@
    Write-Utf8NoBom -Path (Join-Path $srcRun '3-test-gamma.txt') -Text @'
--- response ---
This is only a prose plan with no code.
'@
    $synthetic = @([pscustomobject]@{
        Key = 'st'; Machine = '5600'; Task = 'results'; RunId = 'selftest'
        Folder = '5600\results\ollama-run-selftest-f3be-outputs'; AliasFolder = ''
        Prompt = 'selftest prompt'; PromptKnown = $true; WritePromptIfMissing = $false; TaskType = 'c89'; ExpectedFiles = 3
    })
    # Simulate an existing deferred/ungradable grade file to verify eligibility + backup + replacement.
    Write-Utf8NoBom -Path (Join-Path $srcRun 'eval-grades.csv') -Text "model,score,verdict,reason`ntest-alpha,,ungradable,deferred`ntest-beta,,ungradable,deferred`ntest-gamma,,ungradable,deferred`n" -Lf
    if (-not (Test-RunNeedsVmGrading -RunFolder $srcRun).Eligible) { throw 'SelfTest expected ungradable run to be eligible for VM grading.' }
    $cases = @(New-CaseCatalog -ResultsRoot $results -StagingRoot (Join-Path $work 'staging') -FixturesRoot (Join-Path $work 'fixtures') -StageRunName 'selftest' -SourcesOverride $synthetic)
    if ($cases.Count -ne 3) { throw "SelfTest expected 3 cases, got $($cases.Count)" }
    $vm = [pscustomobject]@{
        Name = 'WinSim'; GuestOs = 'windows'; Transport = 'local'; Host = 'local'; SshUser = 'local'; Port = 22
        GforthPath = $fakeGforth; TestRoot = (Join-Path $guest 'GforthVmTests'); LocalGuestRoot = (Join-Path $guest 'GforthVmTests')
    }
    $manifest = Join-Path $testRoot 'index.csv'
    $snapTaken = $false; $reverted = $false
    $savedBeforeRevert = $true
    $rows = @()
    try {
        New-PreTestSnapshot -Vm $vm; $snapTaken = $true
        foreach ($c in $cases) {
            $r = Invoke-CaseOnVm -Vm $vm -Case $c -WorkRoot $work -ResultsRoot $results -Runners $runners -FixturesRoot (Join-Path $work 'fixtures') -ManifestPath $manifest
            $rows += $r
            if (-not (Test-Path -LiteralPath $r.ResultJson -PathType Leaf)) { $savedBeforeRevert = $false }
        }
        Restore-PreTestSnapshot -Vm $vm; $reverted = $true
    } catch {
        if ($snapTaken -and -not $reverted) {
            try { Restore-PreTestSnapshot -Vm $vm; $reverted = $true } catch { Write-Log "SelfTest revert failed: $($_.Exception.Message)" 'ERROR' }
        }
        throw
    }
    $statuses = $rows | ForEach-Object { $_.Status }
    Write-Log ("SelfTest results: {0}" -f (($rows | ForEach-Object { "{0}={1}" -f $_.TestId, $_.Status }) -join '; '))
    if ($rows.Count -ne 3) { throw "SelfTest expected 3 results, got $($rows.Count)" }
    if (-not ($statuses -contains 'pass')) { throw 'SelfTest expected at least one pass result.' }
    if (-not ($statuses -contains 'not_runnable')) { throw 'SelfTest expected a not_runnable result.' }
    if (-not $savedBeforeRevert) { throw 'SelfTest: result missing before revert.' }
    $indexRows = @(Import-Csv -LiteralPath $manifest)
    if ($indexRows.Count -ne 3) { throw "SelfTest manifest expected 3 rows, got $($indexRows.Count)" }
    Write-TestSummaries -ManifestPath $manifest -ResultsRoot $results
    $summaryPath = Join-Path (Split-Path -Parent $manifest) 'summary.csv'
    if (-not (Test-Path -LiteralPath $summaryPath -PathType Leaf)) { throw 'SelfTest summary.csv was not written.' }
    $summaryRows = @(Import-Csv -LiteralPath $summaryPath)
    if ($summaryRows.Count -ne 3) { throw "SelfTest summary expected 3 rows, got $($summaryRows.Count)." }
    if (-not (@($summaryRows | Where-Object { $_.vm -eq 'WinSim' -and $_.status -eq 'pass' -and [int]$_.checks_passed -ge 1 }).Count -ge 1)) { throw 'SelfTest summary missing passing check counts.' }

    # Verify smoke grading replacement: pass=75/partial, non-pass=50/incorrect, backup kept, run becomes ineligible.
    $updated = @(Update-VmGrades -ResultsRoot $results -Sources $synthetic -Cases $cases -VmNames @($vm.Name))
    if ($updated.Count -ne 1) { throw "SelfTest expected 1 graded run folder, got $($updated.Count)" }
    $gradeRows = @(Import-Csv -LiteralPath (Join-Path $srcRun 'eval-grades.csv') -Encoding UTF8)
    if ($gradeRows.Count -ne 3) { throw "SelfTest expected 3 grade rows, got $($gradeRows.Count)" }
    $alpha = $gradeRows | Where-Object { $_.model -eq 'test-alpha' } | Select-Object -First 1
    $beta = $gradeRows | Where-Object { $_.model -eq 'test-beta' } | Select-Object -First 1
    $gamma = $gradeRows | Where-Object { $_.model -eq 'test-gamma' } | Select-Object -First 1
    if ($alpha.score -ne '75' -or $alpha.verdict -ne 'partial') { throw 'SelfTest grading wrong for pass case test-alpha.' }
    if ($beta.score -ne '75' -or $beta.verdict -ne 'partial') { throw 'SelfTest grading wrong for pass case test-beta.' }
    if ($gamma.score -ne '50' -or $gamma.verdict -ne 'incorrect') { throw 'SelfTest grading wrong for fail case test-gamma.' }
    if (-not (Test-Path -LiteralPath (Join-Path $srcRun 'vm-tests\eval-grades.before-vm.csv') -PathType Leaf)) { throw 'SelfTest did not back up prior eval-grades.csv.' }
    if ((Test-RunNeedsVmGrading -RunFolder $srcRun).Eligible) { throw 'SelfTest graded run should no longer be eligible for VM testing.' }
    Write-Log ("SelfTest PASS: 3 tests processed, manifest rows={0}, summary rows={1}, grade rows={2} (2 pass=75, 1 fail=50), snapshot_simulated={3}, revert_simulated={4}" -f $indexRows.Count, $summaryRows.Count, $gradeRows.Count, $snapTaken, $reverted)
    return $true
}

function Test-ExistingCaseResultAndManifest {
    param($Case, [string]$VmName, [string]$ResultsRoot, [string]$ManifestPath)
    $dir = Get-CaseResultDir -Case $Case -VmName $VmName -ResultsRoot $ResultsRoot
    if (-not (Test-ResultFolderVerified -ResultDir $dir)) { return $false }
    if (-not (Test-Path -LiteralPath $ManifestPath -PathType Leaf)) { return $false }
    $testId = '{0}-{1}' -f ($VmName.ToLowerInvariant()), $Case.CaseId
    $rj = Join-Path $dir 'result.json'
    $hash = Get-Sha256Hex $rj
    try {
        $rows = @(Import-Csv -LiteralPath $ManifestPath -Encoding UTF8 | Where-Object { $_.test_id -eq $testId -and $_.vm -eq $VmName })
    } catch { return $false }
    if ($rows.Count -eq 0) { return $false }
    $row = $rows[$rows.Count - 1]
    return ([string]$row.result_sha256).ToLowerInvariant() -eq $hash
}

function Invoke-RealRun {
    param([string]$ResultsRoot, [string]$WorkRoot, [string]$VmConfigPath, [string]$SnapshotName)
    Assert-Administrator
    Import-Module Hyper-V -ErrorAction Stop
    $vms = @(Select-VmSubset -Vms @(Get-Step6Vms) -OnlyVm $OnlyVm)
    $sources = @(Select-SourceSubset -Sources @(Get-EligibleSources -ResultsRoot $ResultsRoot -OnlySource $OnlySource) -OnlySource $OnlySource)
    if ($sources.Count -eq 0) {
        Write-Log 'No untested/ungraded source runs are eligible; nothing to do.'
        return
    }
    foreach ($vm in $vms) {
        $hv = Get-VM -Name $vm.Name -ErrorAction Stop
        if ([string]$hv.State -ne 'Off') { throw "VM $($vm.Name) is $($hv.State); stop it before snapshotting." }
    }
    Ensure-Fixtures -FixturesRoot (Join-Path $WorkRoot 'fixtures')
    $cases = @(New-CaseCatalog -ResultsRoot $ResultsRoot -StagingRoot (Join-Path $WorkRoot 'staging') -FixturesRoot (Join-Path $WorkRoot 'fixtures') -SourcesOverride $sources)
    $cases = @(Select-CaseSubset -Cases $cases -OnlyModelIndex $OnlyModelIndex -CaseLimit $CaseLimit)
    $isFiltered = (-not [string]::IsNullOrWhiteSpace($OnlySource)) -or ($OnlyModelIndex -gt 0) -or (-not [string]::IsNullOrWhiteSpace($OnlyVm)) -or ($CaseLimit -gt 0)
    if ($isFiltered -and -not $SkipGradeUpdate) {
        throw 'Partial debug filters (-OnlySource/-OnlyModelIndex/-OnlyVm/-CaseLimit) require -SkipGradeUpdate so production grades are not updated from a subset run.'
    }
    Write-Log ("Eligible sources: {0}; catalog ready: {1} cases x {2} VMs (Step-6 HTTP bootstrap)" -f $sources.Count, $cases.Count, $vms.Count)
    if ($isFiltered) {
        Write-Log ("DEBUG SUBSET: source={0} modelIndex={1} caseLimit={2} vm={3} cases={4} vms={5}" -f $OnlySource, $OnlyModelIndex, $CaseLimit, $OnlyVm, $cases.Count, (@($vms | ForEach-Object { $_.Name }) -join ', '))
    }

    $live = Get-Step6Network
    New-Item -ItemType Directory -Path $HttpRoot, (Join-Path $HttpRoot 'incoming'), (Join-Path $WorkRoot 'screenshots') -Force | Out-Null
    Set-Content -LiteralPath (Join-Path $HttpRoot '.server-info.txt') -Value ("{0} {1}" -f $live.Ip, $live.Subnet) -Encoding ASCII
    foreach ($f in @(Get-ChildItem -LiteralPath (Join-Path $HttpRoot 'incoming') -File -ErrorAction SilentlyContinue)) {
        Remove-Item -LiteralPath $f.FullName -Force -ErrorAction SilentlyContinue
    }
    Initialize-Step6ConsoleInput
    $screenDir = Join-Path $WorkRoot ("screenshots-" + $script:RunStamp)
    New-Item -ItemType Directory -Path $screenDir -Force | Out-Null
    $serverProc = $null
    $preserveVmForRecovery = $false
    $currentVm = $null
    try {
        $serverProc = Start-Step6EndpointServer -HostIp $live.Ip -Subnet $live.Subnet -Port 8765 -Root $HttpRoot -LogRoot $WorkRoot
        foreach ($vm in $vms) {
            $pending = @($cases | Where-Object { -not (Test-ExistingCaseResultAndManifest -Case $_ -VmName $vm.Name -ResultsRoot $ResultsRoot -ManifestPath $ManifestPath) })
            if ($pending.Count -eq 0) {
                Write-Log ("VM {0}: all {1} case results already verified; skipping." -f $vm.Name, $cases.Count)
                continue
            }
            $currentVm = $vm
            $snapCreated = $false
            try {
                New-PreTestSnapshot -Vm $vm
                $snapCreated = $true
                $bootstrap = Get-Step6BootstrapCommand -VMName $vm.Name -HostIp $live.Ip -Port 8765
                Write-Log ("{0}: building full payload for {1} pending tests; bootstrap: {2}" -f $vm.Name, $pending.Count, $bootstrap)
                New-Step6FullPayload -Cases $pending -HttpRoot $HttpRoot -HostIp $live.Ip -Port 8765 -CommandTimeout $CommandTimeoutSec -CompileTimeout $CompileTimeoutSec
                Initialize-VmNetworkForTests -Vm $vm
                Start-VM -Name $vm.Name
                Start-Sleep -Seconds 3
                Write-Log ("Started VM {0} (state={1})" -f $vm.Name, (Get-VM -Name $vm.Name).State)
                Open-Step6VmConsole -VMName $vm.Name
                if (-not (Wait-Step6VmLogin -VMName $vm.Name -BootstrapText $bootstrap)) { throw "Aborted by owner at $($vm.Name) login prompt." }
                Start-Sleep -Seconds 2
                Invoke-Step6ConsoleBootstrap -VMName $vm.Name -GuestOs $vm.GuestOs -BootstrapText $bootstrap -ScreensDir $screenDir
                Receive-Step6Results -Vm $vm -PendingCases $pending -ResultsRoot $ResultsRoot -SnapshotName $SnapshotName -HttpRoot $HttpRoot -TimeoutSec $VmRunTimeoutSec -PollMs $PollIntervalMs -ManifestPath $ManifestPath
                Write-Log ("VM {0} tests complete: saved={1}" -f $vm.Name, $pending.Count)
                try {
                    $vc = Get-Step6ConsoleWindow -VMName $vm.Name
                    Save-Step6Screenshot -Proc $vc -Path (Join-Path $screenDir ("{0}-03-tests-complete.png" -f $vm.Name))
                } catch { Write-Log ("screenshot after tests failed: " + $_.Exception.Message) 'WARN' }
                Restore-PreTestSnapshot -Vm $vm
                $snapCreated = $false
                $currentVm = $null
            } catch {
                if ($_.Exception.Message -match 'Result save failed|Timed out waiting for guest result') { $preserveVmForRecovery = $true }
                throw
            } finally {
                if ($currentVm -and $snapCreated -and -not $preserveVmForRecovery) {
                    try { Restore-PreTestSnapshot -Vm $currentVm } catch { Write-Log ("Final revert failed for {0}: {1}" -f $currentVm.Name, $_.Exception.Message) 'ERROR' }
                }
                Get-Process vmconnect -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
            }
        }
    } finally {
        if ($preserveVmForRecovery -and $currentVm) {
            Write-Log ("Leaving VM {0} running because a result was missing/unsaved; recover it before reverting." -f $currentVm.Name) 'ERROR'
        }
        if ($serverProc) { Stop-Step6EndpointServer -Proc $serverProc }
    }
    Write-TestSummaries -ManifestPath $ManifestPath -ResultsRoot $ResultsRoot
    if (-not $SkipGradeUpdate) {
        $vmNames = @($vms | ForEach-Object { [string]$_.Name })
        $updated = @(Update-VmGrades -ResultsRoot $ResultsRoot -Sources $sources -Cases $cases -VmNames $vmNames)
        if (-not $SkipWorkflowRefresh) {
            Invoke-WorkflowRefresh -ResultsRoot $ResultsRoot -UpdatedRunFolders $updated -Sources $sources -EvalRoot $EvalRoot -TestsRoot $TestsRoot -PortableRoot $PortableRoot
        }
    }
}

function Invoke-ApplyGrades {
    param([string]$ResultsRoot, [string]$WorkRoot, [string]$VmConfigPath)
    if ($OnlySource -or $OnlyModelIndex -gt 0 -or $OnlyVm -or $CaseLimit -gt 0) {
        throw 'Debug filters (-OnlySource/-OnlyModelIndex/-OnlyVm/-CaseLimit) are not valid with ApplyGrades.'
    }
    $sources = @(Get-EligibleSources -ResultsRoot $ResultsRoot)
    if ($sources.Count -eq 0) {
        Write-Log 'No untested/ungraded source runs are eligible for grading; nothing to do.'
        return
    }
    $vms = @(Get-Step6Vms)
    Ensure-Fixtures -FixturesRoot (Join-Path $WorkRoot 'fixtures')
    $cases = @(New-CaseCatalog -ResultsRoot $ResultsRoot -StagingRoot (Join-Path $WorkRoot 'staging') -FixturesRoot (Join-Path $WorkRoot 'fixtures') -SourcesOverride $sources)
    $vmNames = @($vms | ForEach-Object { [string]$_.Name })
    $updated = @(Update-VmGrades -ResultsRoot $ResultsRoot -Sources $sources -Cases $cases -VmNames $vmNames)
    if (-not $SkipWorkflowRefresh) {
        Invoke-WorkflowRefresh -ResultsRoot $ResultsRoot -UpdatedRunFolders $updated -Sources $sources -EvalRoot $EvalRoot -TestsRoot $TestsRoot -PortableRoot $PortableRoot
    }
}

# ---------------------------------------------------------------------------
# main
# ---------------------------------------------------------------------------

$exitCode = 0
try {
    New-Item -ItemType Directory -Path $WorkRoot -Force | Out-Null
    $logDir = Join-Path $WorkRoot 'logs'
    New-Item -ItemType Directory -Path $logDir -Force | Out-Null
    $script:LogFile = Join-Path $logDir ("grade-vm-testing-{0}-{1}.log" -f $Mode.ToLowerInvariant(), $script:RunStamp)
    Write-Log ("Grade VM Testing mode=$Mode plan='$PlanPath'")
    Write-Log ("Plan exists: {0}" -f (Test-Path -LiteralPath $PlanPath))
    Write-Log ("ResultsRoot: $ResultsRoot")
    Write-Log ("WorkRoot: $WorkRoot")
    Write-Log ("Manifest: $ManifestPath")
    Write-Log ("Snapshot: $SnapshotName")
    switch ($Mode) {
        'DryRun' {
            $n = Invoke-DryRun -ResultsRoot $ResultsRoot -WorkRoot $WorkRoot -SnapshotName $SnapshotName -VmConfigPath $VmConfigPath
            Write-Log ("DryRun eligible unique cases: {0}" -f $n)
        }
        'SelfTest' {
            [void](Invoke-SelfTest -WorkRoot $WorkRoot -SnapshotName $SnapshotName)
        }
        'Run' {
            Invoke-RealRun -ResultsRoot $ResultsRoot -WorkRoot $WorkRoot -VmConfigPath $VmConfigPath -SnapshotName $SnapshotName
        }
        'ApplyGrades' {
            Invoke-ApplyGrades -ResultsRoot $ResultsRoot -WorkRoot $WorkRoot -VmConfigPath $VmConfigPath
        }
    }
    Write-Log ("Completed mode={0}" -f $Mode)
} catch {
    $exitCode = 1
    Write-Log ("FAILED: {0}" -f $_.Exception.Message) 'ERROR'
    Write-Log ("At: {0}" -f $_.ScriptStackTrace) 'ERROR'
}
exit $exitCode
