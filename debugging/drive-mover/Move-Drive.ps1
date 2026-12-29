<#
.SYNOPSIS
    Interactive drive-to-drive mover. Prompts for a source drive letter, then a
    destination drive letter, then moves the full contents of the source drive
    root to the destination root with Robocopy.

.DESCRIPTION
    Runs Robocopy with /E /MOVE (copy, verify per-file, then delete source) and
    the safe no-overwrite switches /XC /XN /XO. Existing files at the
    destination are never overwritten; name collisions stay on the source.

    Refuses the Windows system drive (C:), the same drive twice, missing or
    not-ready drives. Excludes $RECYCLE.BIN, System Volume Information and
    junction points. Shows a list-only preview and requires typing MOVE before
    changing anything. Writes a timestamped log under .\move-logs\.

.PARAMETER SourceDrive
    Optional source drive letter (G or G:). If omitted, prompts interactively.

.PARAMETER DestinationDrive
    Optional destination drive letter (F or F:). If omitted, prompts interactively.

.PARAMETER PreviewOnly
    Show the Robocopy list-only preview and exit without moving anything.

.PARAMETER AutoConfirm
    Skip the "Type MOVE" confirmation. Intended for scripted use only.
#>
[CmdletBinding()]
param(
    [string]$SourceDrive,
    [string]$DestinationDrive,
    [switch]$PreviewOnly,
    [switch]$AutoConfirm
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$script:ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$script:SystemDriveLetter = $env:SystemDrive.TrimEnd('\', ':').Substring(0, 1).ToUpperInvariant()

function ConvertTo-DriveLetter {
    param([string]$Value)
    if ([string]::IsNullOrWhiteSpace($Value)) { return $null }
    $v = $Value.Trim()
    $v = $v -replace '^"|"$', ''
    $v = $v -replace '[\\/]+$', ''
    if ($v -match '^([A-Za-z]):?$') { return $Matches[1].ToUpperInvariant() }
    return $null
}

function Get-DriveDetails {
    param([string]$Letter)
    $root = $Letter + ':\'
    try {
        $di = [System.IO.DriveInfo]::new($root)
        if (-not $di.IsReady) { return $null }
        return [pscustomobject]@{
            Letter  = $Letter
            Root    = $root
            Label   = $di.VolumeLabel
            Format  = $di.DriveFormat
            Type    = $di.DriveType
            TotalGB = [math]::Round($di.TotalSize / 1GB, 1)
            FreeGB  = [math]::Round($di.AvailableFreeSpace / 1GB, 1)
        }
    }
    catch {
        return $null
    }
}

function Format-DriveSummary {
    param($Details)
    $label = $Details.Label
    if ([string]::IsNullOrWhiteSpace($label)) { $label = '(no label)' }
    return ('{0}:  [{1}, {2}]  {3}  {4} GB free of {5} GB' -f $Details.Letter, $Details.Label, $Details.Type, $Details.Format, $Details.FreeGB, $Details.TotalGB)
}

function Read-DriveLetter {
    param(
        [string]$PromptText,
        [string]$Role,
        [string]$OtherLetter
    )
    while ($true) {
        $raw = Read-Host $PromptText
        if ($null -eq $raw) { return $null }
        $trimmed = $raw.Trim()
        if ($trimmed -match '^(q|quit|exit)$') { return $null }

        $letter = ConvertTo-DriveLetter $trimmed
        if ($null -eq $letter) {
            Write-Host '  Enter one drive letter, for example G or G: (or Q to quit).' -ForegroundColor Yellow
            continue
        }
        if ($letter -eq $script:SystemDriveLetter) {
            Write-Host ("  Refusing {0}: - that is the Windows system drive." -f $letter) -ForegroundColor Yellow
            continue
        }
        if ($Role -eq 'destination' -and $letter -eq $OtherLetter) {
            Write-Host ("  Destination must be different from source {0}:." -f $OtherLetter) -ForegroundColor Yellow
            continue
        }
        $details = Get-DriveDetails $letter
        if ($null -eq $details) {
            Write-Host ("  Drive {0}: was not found or is not ready." -f $letter) -ForegroundColor Yellow
            continue
        }
        return $details
    }
}

function Resolve-GivenDrive {
    param(
        [string]$Value,
        [string]$Role,
        [string]$OtherLetter
    )
    $letter = ConvertTo-DriveLetter $Value
    if ($null -eq $letter) {
        throw ("Invalid {0} drive '{1}'. Use one drive letter like G or G:." -f $Role, $Value)
    }
    if ($letter -eq $script:SystemDriveLetter) {
        throw ("Refusing {0} {1}: - that is the Windows system drive." -f $Role, $letter)
    }
    if ($Role -eq 'destination' -and $letter -eq $OtherLetter) {
        throw ("Destination must be different from source {0}:." -f $OtherLetter)
    }
    $details = Get-DriveDetails $letter
    if ($null -eq $details) {
        throw ("Drive {0}: was not found or is not ready." -f $letter)
    }
    return $details
}

function Get-BaseRobocopyArgs {
    param(
        [string]$SourceRoot,
        [string]$DestRoot
    )
    # /E          copy subdirectories, including empty ones
    # /MOVE       move files and directories (delete from source after copy)
    # /COPY:DAT   copy Data, Attributes, Timestamps (works on exFAT/NTFS, no admin needed)
    # /DCOPY:DAT  same for directories
    # /XC /XN /XO never overwrite an existing destination file; conflicts stay on source
    # /XJ         skip junction points
    # /R:2 /W:2   retry a failed file twice, 2 seconds apart (robocopy default is 1,000,000 retries)
    # /XD         skip recycle bin and System Volume Information on the source root
    $args = @(
        $SourceRoot,
        $DestRoot,
        '/E',
        '/MOVE',
        '/COPY:DAT',
        '/DCOPY:DAT',
        '/XC',
        '/XN',
        '/XO',
        '/XJ',
        '/R:2',
        '/W:2',
        '/XD', '$RECYCLE.BIN', 'System Volume Information'
    )
    return $args
}

try {
    Write-Host ''
    Write-Host '=== Drive Mover (Robocopy) ===' -ForegroundColor Cyan
    Write-Host 'Moves ALL files and folders from the source drive root to the destination drive root.'
    Write-Host 'Existing files at the destination are NOT overwritten; those conflicts stay on the source.'
    Write-Host 'Files deleted from the source do not go to the Recycle Bin.'
    Write-Host ''

    if ([string]::IsNullOrWhiteSpace($SourceDrive)) {
        $src = Read-DriveLetter -PromptText 'Source drive letter (e.g. G or G:), Q to quit' -Role 'source'
    }
    else {
        $src = Resolve-GivenDrive -Value $SourceDrive -Role 'source'
    }
    if ($null -eq $src) {
        Write-Host 'Cancelled. Nothing was changed.'
        exit 0
    }

    if ([string]::IsNullOrWhiteSpace($DestinationDrive)) {
        $dst = Read-DriveLetter -PromptText ("Destination drive letter (source is {0}:), Q to quit" -f $src.Letter) -Role 'destination' -OtherLetter $src.Letter
    }
    else {
        $dst = Resolve-GivenDrive -Value $DestinationDrive -Role 'destination' -OtherLetter $src.Letter
    }
    if ($null -eq $dst) {
        Write-Host 'Cancelled. Nothing was changed.'
        exit 0
    }

    Write-Host ''
    Write-Host ('Source     : ' + (Format-DriveSummary $src)) -ForegroundColor Cyan
    Write-Host ('Destination: ' + (Format-DriveSummary $dst)) -ForegroundColor Cyan
    Write-Host ''
    Write-Host 'WARNING: this MOVES the full contents of the source drive root and deletes' -ForegroundColor Yellow
    Write-Host 'the moved originals from that drive. Check the preview below carefully.' -ForegroundColor Yellow
    Write-Host ''

    # List-only preview (reads metadata; changes nothing).
    $previewArgs = (Get-BaseRobocopyArgs -SourceRoot $src.Root -DestRoot $dst.Root) + @('/L', '/NFL', '/NDL', '/NP')
    Write-Host 'Building a list-only preview (nothing is changed yet)...' -ForegroundColor Cyan
    $oldEap = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    $previewOut = & robocopy.exe @previewArgs 2>&1
    $previewExit = $LASTEXITCODE
    $ErrorActionPreference = $oldEap

    foreach ($line in $previewOut) { Write-Host $line }
    if ($previewExit -ge 8) {
        Write-Host ''
        Write-Host ("Robocopy could not build a clean preview (exit code {0}). Nothing was changed." -f $previewExit) -ForegroundColor Red
        exit 1
    }

    Write-Host ''
    if ($PreviewOnly) {
        Write-Host 'Preview only. Nothing was changed.'
        exit 0
    }

    if (-not $AutoConfirm) {
        $answer = Read-Host 'Type MOVE to start moving files, or just press Enter to cancel'
        if ($null -eq $answer -or $answer.Trim() -ine 'MOVE') {
            Write-Host 'Cancelled. Nothing was changed.'
            exit 0
        }
    }

    $logDir = Join-Path $script:ScriptDir 'move-logs'
    if (-not (Test-Path -LiteralPath $logDir -PathType Container)) {
        New-Item -ItemType Directory -Path $logDir -Force | Out-Null
    }
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $logPath = Join-Path $logDir ("Move-Drive_{0}_to_{1}_{2}.log" -f $src.Letter, $dst.Letter, $stamp)
    $actualArgs = (Get-BaseRobocopyArgs -SourceRoot $src.Root -DestRoot $dst.Root) + @('/NFL', '/NDL', '/NP', '/TEE', ("/LOG+:" + $logPath))

    Write-Host ''
    Write-Host 'Robocopy is running. Do not unplug either drive until this finishes.' -ForegroundColor Cyan
    Write-Host ('Log file: ' + $logPath)
    Write-Host ''

    $ErrorActionPreference = 'Continue'
    & robocopy.exe @actualArgs
    $rc = $LASTEXITCODE
    $ErrorActionPreference = $oldEap

    Write-Host ''
    if ($rc -ge 8) {
        Write-Host ("Robocopy finished with ERRORS (exit code {0}). Some files may not have moved and may remain on the source drive." -f $rc) -ForegroundColor Red
        Write-Host ('Review the log: ' + $logPath) -ForegroundColor Red
        exit 1
    }

    Write-Host ("Move finished (robocopy exit code {0}; 0-7 means success)." -f $rc) -ForegroundColor Green
    Write-Host 'Any file that already existed at the destination (same relative path), or failed to copy, was left on the source drive.' -ForegroundColor Yellow
    Write-Host ('Log file: ' + $logPath)
    exit 0
}
catch {
    Write-Host ''
    Write-Host ('ERROR: ' + $_.Exception.Message) -ForegroundColor Red
    exit 1
}
