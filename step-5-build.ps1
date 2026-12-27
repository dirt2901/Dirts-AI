#Requires -Version 5.1
param(
    [ValidateSet('f3be', 'cc0f', '6502plan', 'bfd3')]
    [string]$SourceKey = 'f3be',
    [int]$ModelIndex = 1,
    [int]$Port = 8765,
    [string]$HttpRoot = ''
)
$ErrorActionPreference = 'Stop'
function Write-Utf8NoBom {
    param([string]$Path, [string]$Text, [switch]$Lf)
    if ($Lf) { $Text = $Text.Replace("`r`n", "`n") }
    [IO.File]::WriteAllText($Path, $Text, (New-Object System.Text.UTF8Encoding($false)))
}

$plansRoot = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($HttpRoot)) { $HttpRoot = Join-Path $plansRoot 'http-server' }
$mainScript = Join-Path $plansRoot 'grade-vm-testing.ps1'
$sourceRoot = 'C:\Users\dirt\projects\results\ai-results'
$sourceMap = @{
    f3be = [pscustomobject]@{ Folder = '5600\results\ollama-run-20261208-005427844-f3be-outputs'; RunBase = 'ollama-run-20261208-005427844-f3be' }
    cc0f = [pscustomobject]@{ Folder = '5600\results\ollama-run-20261209-182927373-cc0f-outputs'; RunBase = 'ollama-run-20261209-182927373-cc0f' }
    '6502plan' = [pscustomobject]@{ Folder = '5600\make-a-plan\ollama-make-a-plan-to-build-a-6502-emulator-using-gforth-20261204-220215-outputs'; RunBase = 'ollama-make-a-plan-to-build-a-6502-emulator-using-gforth-20261204-220215' }
    bfd3 = [pscustomobject]@{ Folder = '5600\create-using-gforth\ollama-run-20261207-081709470-bfd3-outputs'; RunBase = 'ollama-run-20261207-081709470-bfd3' }
}
$src = $sourceMap[$SourceKey]
$srcRun = Join-Path $sourceRoot $src.Folder
if (-not (Test-Path -LiteralPath $srcRun -PathType Container)) { throw "Source run folder not found: $srcRun" }
$answerFiles = @(Get-ChildItem -LiteralPath $srcRun -File -Filter '*.txt' | Where-Object { $_.Name -match '^\d+-.+\.txt$' -and [int]([regex]::Match($_.Name, '^(\d+)-').Groups[1].Value) -eq $ModelIndex })
if ($answerFiles.Count -eq 0) { throw "ModelIndex $ModelIndex not found in $srcRun" }
$answerName = $answerFiles[0].Name

# Host Default Switch IP from server info or live discovery.
$hostIp = $null
$infoPath = Join-Path $HttpRoot '.server-info.txt'
if (Test-Path -LiteralPath $infoPath -PathType Leaf) {
    $parts = (Get-Content -LiteralPath $infoPath -Raw).Trim() -split '\s+'
    if ($parts.Count -ge 1 -and $parts[0] -match '^\d+\.\d+\.\d+\.\d+$') { $hostIp = $parts[0] }
}
if (-not $hostIp) {
    $h = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceAlias -like '*Default Switch*' -and $_.IPAddress -notlike '169.254.*' } | Select-Object -First 1
    if (-not $h) { throw 'Could not find host Default Switch IPv4 address. Run step-1.bat/step-3.bat first.' }
    $hostIp = $h.IPAddress
}
$baseUrl = "http://{0}:{1}" -f $hostIp, $Port

# Stage exactly one case with the main script's DryRun extractor.
New-Item -ItemType Directory -Path $HttpRoot -Force | Out-Null
$work = Join-Path $plansRoot 'debug-runs\_step5_build'
if (Test-Path -LiteralPath $work) { Remove-Item -LiteralPath $work -Recurse -Force }
$stageResults = Join-Path $work 'results'
$stageWork = Join-Path $work 'mainwork'
$destRun = Join-Path $stageResults $src.Folder
New-Item -ItemType Directory -Path $destRun, (Split-Path -Parent (Join-Path $stageResults ((Split-Path -Parent $src.Folder)))) -Force | Out-Null
Get-ChildItem -LiteralPath $srcRun -File -Filter '*.txt' | Copy-Item -Destination $destRun -Force
$srcCsv = Join-Path (Split-Path -Parent $srcRun) ($src.RunBase + '.csv')
if (Test-Path -LiteralPath $srcCsv -PathType Leaf) {
    $csvDest = Join-Path (Split-Path -Parent $destRun) ($src.RunBase + '.csv')
    Copy-Item -LiteralPath $srcCsv -Destination $csvDest -Force
}
$stageArgs = @('-NoProfile','-ExecutionPolicy','Bypass','-File',$mainScript,'-Mode','DryRun','-ResultsRoot',$stageResults,'-WorkRoot',$stageWork,'-ManifestPath',(Join-Path $stageWork 'index.csv'),'-OnlySource',$SourceKey,'-OnlyModelIndex',[string]$ModelIndex)
$stageOut = & powershell.exe @stageArgs 2>&1
if ($LASTEXITCODE -ne 0) { $stageOut | ForEach-Object { Write-Host $_ }; throw "Staging failed (exit $LASTEXITCODE)" }
$stagedRoot = Join-Path $stageWork 'staging\staging'
$selected = $null
foreach ($d in @(Get-ChildItem -LiteralPath $stagedRoot -Directory)) {
    $cj = Join-Path $d.FullName 'case.json'
    if (-not (Test-Path -LiteralPath $cj -PathType Leaf)) { continue }
    try {
        $meta = Get-Content -LiteralPath $cj -Raw -Encoding UTF8 | ConvertFrom-Json
        if ([string]$meta.model_file -eq $answerName) { $selected = $d; break }
    } catch { }
}
if (-not $selected) { throw "Could not find staged case for $answerName under $stagedRoot" }
$testId = $selected.Name
$caseMeta = Get-Content -LiteralPath (Join-Path $selected.FullName 'case.json') -Raw -Encoding UTF8 | ConvertFrom-Json

# Build payload directory.
$payload = Join-Path $HttpRoot 'payload'
if (Test-Path -LiteralPath $payload) { Remove-Item -LiteralPath $payload -Recurse -Force }
New-Item -ItemType Directory -Path (Join-Path $payload 'artifacts'), (Join-Path $payload 'inputs'), (Join-Path $payload 'work') -Force | Out-Null
$artSrc = Join-Path $selected.FullName 'artifacts'
$inpSrc = Join-Path $selected.FullName 'inputs'
if (Test-Path -LiteralPath $artSrc) { Copy-Item -Path (Join-Path $artSrc '*') -Destination (Join-Path $payload 'artifacts') -Recurse -Force -ErrorAction SilentlyContinue }
if (Test-Path -LiteralPath $inpSrc) { Copy-Item -Path (Join-Path $inpSrc '*') -Destination (Join-Path $payload 'inputs') -Recurse -Force -ErrorAction SilentlyContinue }
$artifactNames = @(Get-ChildItem -LiteralPath (Join-Path $payload 'artifacts') -File | Sort-Object Name | ForEach-Object { $_.Name })
$manifest = [ordered]@{
    test_id = $testId
    source_key = $SourceKey
    source_folder = $src.Folder
    model_index = $ModelIndex
    model_file = $answerName
    model = $caseMeta.model
    task_type = $caseMeta.task_type
    artifacts = $artifactNames
    built_at = (Get-Date).ToString('o')
}
Write-Utf8NoBom -Path (Join-Path $payload 'manifest.json') -Text (($manifest | ConvertTo-Json -Depth 6) + "`n") -Lf

$runPs = @'
param([Parameter(Mandatory=$true)][string]$Root)
$ErrorActionPreference='Continue'
$TestId=$env:VM_TEST_ID; $Base=$env:VM_TEST_BASE
Set-Location (Join-Path $Root 'work')
$gf='C:\Program Files (x86)\gforth\gforth.exe'
$n=0;$ran=0;$failed=0;$timedout=0;$commands=@()
foreach($f in @(Get-ChildItem (Join-Path $Root 'artifacts') -File | Sort-Object Name)){
  $ext=$f.Extension.ToLowerInvariant(); $exe=$null;$arg=$null;$kind='gforth'
  if($ext -in '.fs','.fth','.forth'){ $exe=$gf; $arg='"'+$f.FullName+'"' }
  elseif($ext -eq '.ps1'){ $kind='powershell'; $exe=(Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'); $arg='-NoProfile -NonInteractive -ExecutionPolicy Bypass -File "'+$f.FullName+'"' }
  elseif($ext -eq '.py'){ $py=Get-Command python.exe,python3.exe -ErrorAction SilentlyContinue | Select-Object -First 1; if($py){ $kind='python'; $exe=$py.Path; $arg='"'+$f.FullName+'"' } }
  if(-not $exe){ continue }
  $n++;$ran++
  $o=Join-Path $Root ("cmd-$n.out"); $e=Join-Path $Root ("cmd-$n.err")
  try {
    $psi=New-Object Diagnostics.ProcessStartInfo
    $psi.FileName=$exe; $psi.Arguments=$arg; $psi.UseShellExecute=$false
    $psi.RedirectStandardInput=$true; $psi.RedirectStandardOutput=$true; $psi.RedirectStandardError=$true; $psi.CreateNoWindow=$true
    $pr=New-Object Diagnostics.Process; $pr.StartInfo=$psi; [void]$pr.Start()
    try { $pr.StandardInput.Close() } catch {}
    $ot=$pr.StandardOutput.ReadToEndAsync(); $et=$pr.StandardError.ReadToEndAsync()
    if(-not $pr.WaitForExit(60000)){
      try{ & (Join-Path $env:SystemRoot 'System32\taskkill.exe') /PID $pr.Id /T /F 2>$null | Out-Null }catch{}
      try{ $pr.Kill() }catch{}
      try{ [void]$pr.WaitForExit(1500) }catch{}
      $timedout++;$failed++;$rc=124
    } else { $rc=$pr.ExitCode; if($rc -ne 0){$failed++} }
    try{ [IO.File]::WriteAllText($o,$ot.GetAwaiter().GetResult(),(New-Object Text.UTF8Encoding($false))) }catch{}
    try{ [IO.File]::WriteAllText($e,$et.GetAwaiter().GetResult(),(New-Object Text.UTF8Encoding($false))) }catch{}
  } catch { $rc=125; $failed++ }
  $commands += [ordered]@{kind=$kind;artifact=$f.Name;exit_code=$rc}
  Write-Host ("DEBUG_CMD {0} exit={1}" -f $f.Name,$rc)
}
if($ran -eq 0){$status='not_runnable'} elseif($timedout -gt 0){$status='timeout'} elseif($failed -eq 0){$status='pass'} elseif($failed -lt $ran){$status='partial'} else {$status='fail'}
$res=[ordered]@{test_id=$TestId;os='windows';status=$status;ran=$ran;failed=$failed;timeouts=$timedout;commands=@($commands)}
$json=$res | ConvertTo-Json -Depth 8
$rj=Join-Path $Root 'result.json'; [IO.File]::WriteAllText($rj,$json,(New-Object Text.UTF8Encoding($false)))
Write-Host ("DEBUG_RESULT test_id=$TestId status=$status ran=$ran failed=$failed timeouts=$timedout")
$uploaded=$false
try {
  Invoke-WebRequest -UseBasicParsing -Method Post -Uri "$Base/result/$TestId" -ContentType 'application/json' -Body $json | Out-Null
  $uploaded=$true; Write-Host 'DEBUG_UPLOAD ok POST'
} catch { Write-Host ("DEBUG_UPLOAD POST failed: " + $_.Exception.Message) }
if(-not $uploaded){
  try {
    $b=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($json)).TrimEnd('=').Replace('+','-').Replace('/','_')
    Invoke-WebRequest -UseBasicParsing -Uri ("$Base/result/$TestId?data=" + [Uri]::EscapeDataString($b)) | Out-Null
    Write-Host 'DEBUG_UPLOAD ok GET'
  } catch { Write-Host ("DEBUG_UPLOAD failed: " + $_.Exception.Message) }
}
'@
Write-Utf8NoBom -Path (Join-Path $payload 'run.ps1') -Text $runPs

$runSh = @'
#!/bin/sh
# Run artifacts for one staged test and upload result.json to the host.
ROOT="$1"
if [ -z "$ROOT" ]; then ROOT="$(pwd)"; fi
BASE="${VM_TEST_BASE:-}"
TEST_ID="${VM_TEST_ID:-unknown}"
mkdir -p "$ROOT/work"
cd "$ROOT/work" || exit 1
case "$(uname -s)" in
  FreeBSD) GF="/usr/local/bin/gforth" ;;
  *) GF="gforth" ;;
esac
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
ran=0; failed=0; timedout=0; n=0; commands=""
run_one() {
  kind="$1"; file="$2"; shift 2
  n=$((n+1)); ran=$((ran+1))
  artifact=""
  for last in "$@"; do artifact="$last"; done
  rm -f "$ROOT/.priv_used"
  if [ -n "$artifact" ] && grep -Eiq '(^|[^A-Za-z0-9_])(sudo|su|doas|pkexec)([^A-Za-z0-9_]|$)' "$artifact" 2>/dev/null; then
    rc=126
    echo "privilege escalation disabled during automated tests: $(basename "$artifact") references sudo/su/doas/pkexec" >"$ROOT/cmd-$n.err"
  elif command -v timeout >/dev/null 2>&1; then
    if command -v setsid >/dev/null 2>&1; then
      timeout 60 setsid "$@" </dev/null >"$ROOT/cmd-$n.out" 2>"$ROOT/cmd-$n.err"; rc=$?
    else
      timeout 60 "$@" </dev/null >"$ROOT/cmd-$n.out" 2>"$ROOT/cmd-$n.err"; rc=$?
    fi
  else
    if command -v setsid >/dev/null 2>&1; then
      setsid "$@" </dev/null >"$ROOT/cmd-$n.out" 2>"$ROOT/cmd-$n.err"; rc=$?
    else
      "$@" </dev/null >"$ROOT/cmd-$n.out" 2>"$ROOT/cmd-$n.err"; rc=$?
    fi
  fi
  if [ -f "$ROOT/.priv_used" ]; then
    if [ "$rc" -eq 0 ]; then rc=126; fi
    if ! grep -q 'privilege escalation disabled' "$ROOT/cmd-$n.err" 2>/dev/null; then
      echo "privilege escalation disabled during automated tests: command invoked sudo/su/doas/pkexec" >>"$ROOT/cmd-$n.err"
    fi
  fi
  echo "DEBUG_CMD $file rc=$rc"
  if [ "$rc" -eq 124 ]; then timedout=$((timedout+1)); failed=$((failed+1)); elif [ "$rc" -ne 0 ]; then failed=$((failed+1)); fi
  if [ -n "$commands" ]; then commands="$commands,"; fi
  commands="$commands{\"kind\":\"$kind\",\"artifact\":\"$file\",\"exit_code\":$rc}"
}
for f in "$ROOT"/artifacts/*.fs "$ROOT"/artifacts/*.fth "$ROOT"/artifacts/*.forth; do
  [ -f "$f" ] || continue
  run_one gforth "$(basename "$f")" "$GF" "$f"
done
for f in "$ROOT"/artifacts/*.sh; do
  [ -f "$f" ] || continue
  run_one sh "$(basename "$f")" sh "$f"
done
if command -v python3 >/dev/null 2>&1; then
  for f in "$ROOT"/artifacts/*.py; do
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
RESULT="{\"test_id\":\"$TEST_ID\",\"os\":\"posix\",\"status\":\"$status\",\"ran\":$ran,\"failed\":$failed,\"timeouts\":$timedout,\"commands\":[$commands]}"
printf '%s\n' "$RESULT" > "$ROOT/result.json"
echo "DEBUG_RESULT test_id=$TEST_ID status=$status ran=$ran failed=$failed timeouts=$timedout"
uploaded=0
if command -v curl >/dev/null 2>&1; then
  if curl -fsS -X POST -H 'Content-Type: application/json' --data-binary @"$ROOT/result.json" "$BASE/result/$TEST_ID" >/dev/null 2>&1; then
    echo "DEBUG_UPLOAD ok POST"; uploaded=1
  fi
fi
if [ "$uploaded" -eq 0 ]; then
  B64=""
  if command -v base64 >/dev/null 2>&1; then
    B64="$(base64 "$ROOT/result.json" | tr -d '\r\n' | tr '+/' '-_' | tr -d '=')"
  elif command -v openssl >/dev/null 2>&1; then
    B64="$(openssl base64 -A -in "$ROOT/result.json" | tr '+/' '-_' | tr -d '=')"
  fi
  if [ -n "$B64" ]; then
    URL="$BASE/result/$TEST_ID?data=$B64"
    if command -v curl >/dev/null 2>&1 && curl -fsS "$URL" >/dev/null 2>&1; then echo "DEBUG_UPLOAD ok GET"; uploaded=1
    elif command -v wget >/dev/null 2>&1 && wget -qO /dev/null "$URL"; then echo "DEBUG_UPLOAD ok GET"; uploaded=1
    elif command -v fetch >/dev/null 2>&1 && fetch -q -o /dev/null "$URL"; then echo "DEBUG_UPLOAD ok GET"; uploaded=1
    fi
  fi
fi
if [ "$uploaded" -eq 0 ]; then echo "DEBUG_UPLOAD failed"; fi
'@
Write-Utf8NoBom -Path (Join-Path $payload 'run.sh') -Text $runSh -Lf

$tar = (Get-Command tar.exe -ErrorAction Stop).Source
$tgz = Join-Path $HttpRoot 'payload.tgz'
if (Test-Path -LiteralPath $tgz) { Remove-Item -LiteralPath $tgz -Force }
& $tar -czf $tgz -C $payload .
if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $tgz)) { throw "tar failed creating $tgz" }

$bootPs = @'
$ErrorActionPreference='Continue'
$Base='@@BASE@@'
$TestId='@@TESTID@@'
$Work=Join-Path $env:TEMP ("gforth-vm-tests\" + $TestId)
New-Item -ItemType Directory -Force -Path $Work | Out-Null
Write-Host "DEBUG_BOOT downloading $Base/payload.tgz"
$tgz=Join-Path $Work 'payload.tgz'
try { Invoke-WebRequest -UseBasicParsing -Uri "$Base/payload.tgz" -OutFile $tgz } catch { Write-Host ("DEBUG_ERROR download-failed: " + $_.Exception.Message); return }
& tar.exe -xzf $tgz -C $Work
if ($LASTEXITCODE -ne 0) { Write-Host 'DEBUG_ERROR extract-failed'; return }
$env:VM_TEST_BASE=$Base
$env:VM_TEST_ID=$TestId
$runPath=Join-Path $Work 'run.ps1'
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File $runPath $Work
'@
Write-Utf8NoBom -Path (Join-Path $HttpRoot 'boot.ps1') -Text ($bootPs.Replace('@@BASE@@', $baseUrl).Replace('@@TESTID@@', $testId))

$bootSh = @'
#!/bin/sh
BASE='@@BASE@@'
TEST_ID='@@TESTID@@'
export VM_TEST_BASE="$BASE"
export VM_TEST_ID="$TEST_ID"
WORK="/tmp/gforth-vm-tests/$TEST_ID"
mkdir -p "$WORK" || exit 1
echo "DEBUG_BOOT downloading $BASE/payload.tgz"
if command -v curl >/dev/null 2>&1; then
  curl -fsS -o "$WORK/payload.tgz" "$BASE/payload.tgz" || { echo "DEBUG_ERROR download-failed"; exit 1; }
elif command -v wget >/dev/null 2>&1; then
  wget -q -O "$WORK/payload.tgz" "$BASE/payload.tgz" || { echo "DEBUG_ERROR download-failed"; exit 1; }
elif command -v fetch >/dev/null 2>&1; then
  fetch -q -o "$WORK/payload.tgz" "$BASE/payload.tgz" || { echo "DEBUG_ERROR download-failed"; exit 1; }
else
  echo "DEBUG_ERROR no-downloader"
  exit 1
fi
if ! tar -xzf "$WORK/payload.tgz" -C "$WORK"; then
  echo "DEBUG_ERROR extract-failed"
  exit 1
fi
sh "$WORK/run.sh" "$WORK"
'@
Write-Utf8NoBom -Path (Join-Path $HttpRoot 'boot.sh') -Text ($bootSh.Replace('@@BASE@@', $baseUrl).Replace('@@TESTID@@', $testId)) -Lf

Write-Host ("Step 5 build complete for {0} / {1}" -f $SourceKey, $answerName)
Write-Host ("Test ID     : {0}" -f $testId)
Write-Host ("Base URL    : {0}" -f $baseUrl)
Write-Host ("Payload     : {0} ({1} bytes)" -f $tgz, (Get-Item -LiteralPath $tgz).Length)
Write-Host ("Boot Win11  : {0}" -f (Join-Path $HttpRoot 'boot.ps1'))
Write-Host ("Boot POSIX  : {0}" -f (Join-Path $HttpRoot 'boot.sh'))
Write-Host ("Artifacts   : {0}" -f (($artifactNames -join ', ')))

# Do not leave the temporary staging copy behind.
if (Test-Path -LiteralPath $work) {
    Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
}
