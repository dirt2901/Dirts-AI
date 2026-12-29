# NIAH Windows guest install-test bootstrap (served to Win11 VM as boot.ps1).
# Downloads install.bat/install.ps1 from the host test server, runs the
# installer unattended with -Yes, checks the installed NIAH, and posts a result.
$ErrorActionPreference = 'Continue'
$Base = '@@BASE@@'
$VmName = '@@VMNAME@@'
$TestId = '@@TESTID@@'
$TimeoutSec = [int]@@TIMEOUTSEC@@
$Work = Join-Path $env:TEMP 'niah-install-test'
if (Test-Path -LiteralPath $Work) { Remove-Item -LiteralPath $Work -Recurse -Force -ErrorAction SilentlyContinue }
New-Item -ItemType Directory -Force -Path $Work | Out-Null
$outLog = Join-Path $Work 'install.out.txt'
$errLog = Join-Path $Work 'install.err.txt'
$started = Get-Date
$finished = $started
$result = [ordered]@{
    test_id       = $TestId
    vm            = $VmName
    guest_os      = 'windows'
    installer     = 'install.bat -Yes'
    exit_code     = -1
    timed_out     = $false
    installed     = $false
    installed_dir = ''
    post_check    = ''
    post_check_ok = $false
    started_at    = $started.ToString('o')
    finished_at   = $finished.ToString('o')
    duration_s    = 0.0
    status        = 'error'
    output_tail   = @()
}
try {
    Write-Host "NIAH_TEST downloading installer from $Base"
    Invoke-WebRequest -UseBasicParsing -Uri "$Base/install.bat" -OutFile (Join-Path $Work 'install.bat')
    Invoke-WebRequest -UseBasicParsing -Uri "$Base/install.ps1" -OutFile (Join-Path $Work 'install.ps1')
    $started = Get-Date
    $result.started_at = $started.ToString('o')
    $env:NIAH_NO_PAUSE = '1'
    $bat = Join-Path $Work 'install.bat'
    Write-Host "NIAH_TEST running: $bat -Yes"
    $arg = '/c "' + $bat + '" -Yes'
    $p = Start-Process -FilePath $env:ComSpec -ArgumentList $arg -RedirectStandardOutput $outLog -RedirectStandardError $errLog -PassThru -WindowStyle Hidden
    if (-not $p.WaitForExit($TimeoutSec * 1000)) {
        $result.timed_out = $true
        $result.exit_code = 124
        try { & taskkill.exe /PID $p.Id /T /F | Out-Null } catch {}
    } else {
        $result.exit_code = [int]$p.ExitCode
    }
    $finished = Get-Date
    $result.finished_at = $finished.ToString('o')
    $result.duration_s = [math]::Round(($finished - $started).TotalSeconds, 2)

    $lines = @()
    if (Test-Path -LiteralPath $outLog) { $lines += @(Get-Content -LiteralPath $outLog -Encoding UTF8 -ErrorAction SilentlyContinue) }
    if (Test-Path -LiteralPath $errLog) { $lines += @(Get-Content -LiteralPath $errLog -Encoding UTF8 -ErrorAction SilentlyContinue) }
    $tail = @()
    foreach ($line in @($lines | Select-Object -Last 60)) {
        $s = [string]$line
        if ($s.Length -gt 300) { $s = $s.Substring(0, 300) }
        $tail += $s
    }
    $result.output_tail = $tail

    $installDir = Join-Path $env:LOCALAPPDATA 'Programs\niah'
    $result.installed_dir = $installDir
    $result.installed = (Test-Path -LiteralPath (Join-Path $installDir 'install.json')) -and (Test-Path -LiteralPath (Join-Path $installDir 'niah.bat'))
    if ($result.installed) {
        try {
            # Simulate a new terminal: the installer may have just updated PATH.
            $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
            $batFinal = Join-Path $installDir 'niah.bat'
            $pc = & cmd.exe /c "`"$batFinal`" --version" 2>&1
            $pcText = (($pc | Out-String).Trim() -replace "\r?\n", ' | ')
            if ($pcText.Length -gt 300) { $pcText = $pcText.Substring(0, 300) }
            $result.post_check = $pcText
            $result.post_check_ok = ($pcText -match 'niah')
        } catch {
            $result.post_check = 'post-check error: ' + $_.Exception.Message
        }
    }
    if ($result.timed_out) {
        $result.status = 'timeout'
    } elseif ($result.exit_code -eq 0 -and $result.installed -and $result.post_check_ok) {
        $result.status = 'pass'
    } else {
        $result.status = 'fail'
    }
} catch {
    $finished = Get-Date
    $result.status = 'error'
    $result.finished_at = $finished.ToString('o')
    $result.duration_s = [math]::Round(($finished - $started).TotalSeconds, 2)
    $result.post_check = 'runner error: ' + $_.Exception.Message
}

$json = $result | ConvertTo-Json -Depth 6
[IO.File]::WriteAllText((Join-Path $Work 'result.json'), $json, (New-Object System.Text.UTF8Encoding($false)))
$uploaded = $false
try {
    Invoke-WebRequest -UseBasicParsing -Method Post -Uri "$Base/result/$TestId" -ContentType 'application/json' -Body $json -TimeoutSec 15 | Out-Null
    $uploaded = $true
} catch {}
if (-not $uploaded) {
    try {
        $b = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($json)).TrimEnd('=').Replace('+', '-').Replace('/', '_')
        Invoke-WebRequest -UseBasicParsing -Uri ("$Base/result/$TestId" + '?data=' + [Uri]::EscapeDataString($b)) -TimeoutSec 15 | Out-Null
        $uploaded = $true
    } catch {}
}
Write-Host ("NIAH_TEST_RESULT status={0} exit_code={1} uploaded={2}" -f $result.status, $result.exit_code, $uploaded)
if (-not $uploaded) { Write-Host 'NIAH_TEST_ERROR result upload failed' }
