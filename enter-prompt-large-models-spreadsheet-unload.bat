@echo off
setlocal EnableExtensions DisableDelayedExpansion

rem ===========================================================================
rem  Ollama prompt run -> spreadsheet (CSV)
rem
rem  Template: C:\Users\dirt\tests\enter-prompt-large-models-spreadsheet.bat
rem    same model list, same `ollama run --verbose --nowordwrap`, same 2>&1,
rem    same `ollama ps` capture, same CSV columns, same interactive-or-argument
rem    prompt.
rem  Difference: after each row is recorded, the model is unloaded with
rem    `ollama stop` and /api/ps is polled until it is really gone. Ollama
rem    otherwise keeps a model in memory for 5 minutes (the "4 minutes from
rem    now" line in `ollama ps`), so the next model in the list would start
rem    with RAM/VRAM the previous one still holds and get split with the CPU.
rem    `ollama ps` is read before the unload, so the CSV columns are unchanged;
rem    a model that refuses to unload is listed in the -failed.txt file and
rem    counted at the end.
rem
rem  Run:
rem    enter-prompt-large-models-spreadsheet.bat "your prompt here"
rem    enter-prompt-large-models-spreadsheet.bat        (asks for the prompt)
rem
rem  Output (in this script's folder):
rem    ollama-<prompt-slug>-<yyyymmdd-hhmmss>.csv          <- the spreadsheet
rem    ollama-<prompt-slug>-<yyyymmdd-hhmmss>.done         <- completion marker
rem    ollama-<prompt-slug>-<yyyymmdd-hhmmss>-failed.txt   <- failed/skipped models
rem    ollama-<prompt-slug>-<yyyymmdd-hhmmss>-outputs\     <- cleaned text per model
rem
rem  Spreadsheet columns
rem    run_index, timestamp, model, prompt, prompt_chars, exit_code,
rem    verbose_total_duration_s, verbose_load_duration_s,
rem    verbose_prompt_eval_count, verbose_prompt_eval_duration_s,
rem    verbose_prompt_eval_rate, verbose_eval_count,
rem    verbose_eval_duration_s, verbose_eval_rate,
rem    ps_running, ps_size_bytes, ps_size_vram_bytes, ps_processor_derived,
rem    ps_context_length, ps_runner, ps_expires_at, ps_parent_model,
rem    ps_parameter_size, ps_quantization, output_chars, output_path, notes
rem  Durations are converted to seconds; rates stay tokens/second.
rem  ps_processor_derived is computed from size_vram (0 => 100% CPU).
rem
rem  Test a subset without editing the list:
rem    set MODELS_OVERRIDE=qwen2.5-coder:0.5b,lfm3:latest
rem  Models not installed are recorded as MODEL_NOT_INSTALLED and skipped.
rem
rem  WARNING: the full list is ~100 models. On a CPU-only host the large ones
rem  take minutes each, so a full pass can run for hours. Press Ctrl+C to stop;
rem  rows already written stay in the CSV.
rem
rem  Exit code: 0 if every attempted run succeeded, 1 if any run failed.
rem  Skipped (not installed) models are recorded in the spreadsheet and listed,
rem  but they do not by themselves make the exit code 1.
rem ===========================================================================

cd /d "%~dp0"

rem --- prompt -----------------------------------------------------------------
set "PROMPT_TEXT="
if not "%~1"=="" set "PROMPT_TEXT=%~1"
if not defined PROMPT_TEXT set /p "PROMPT_TEXT=Enter prompt and press Enter: "
if not defined PROMPT_TEXT (
    echo No prompt entered. Exiting.
    endlocal
    exit /b 1
)

rem --- file names derived from the prompt -------------------------------------
set "PS_NAME=$p=$env:PROMPT_TEXT;$s=($p.ToLower() -replace '[^a-z0-9]+','-').Trim('-');if($s.Length -gt 60){$s=$s.Substring(0,60).Trim('-')};if(-not $s){$s='prompt'};$s + '-' + (Get-Date).ToString('yyyyMMdd-HHmmss')"
for /f "usebackq delims=" %%S in (`powershell -NoProfile -Command "%PS_NAME%"`) do set "BASE=%%S"
if not defined BASE set "BASE=prompt"

set "CSV_FILE=%~dp0ollama-%BASE%.csv"
set "DONE_FILE=%~dp0ollama-%BASE%.done"
set "FAILED_FILE=%~dp0ollama-%BASE%-failed.txt"
set "OUT_DIR=%~dp0ollama-%BASE%-outputs"
set "RAW_FILE=%TEMP%\ollama-csv-raw-%RANDOM%%RANDOM%.txt"
set "RES_FILE=%TEMP%\ollama-csv-res-%RANDOM%%RANDOM%.txt"
if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"
if exist "%FAILED_FILE%" del /f /q "%FAILED_FILE%"

set "RUN_INDEX=0"
set "FAILED_COUNT=0"
set "SKIPPED_COUNT=0"
set "UNLOAD_FAILS=0"

for /f "usebackq delims=" %%C in (`powershell -NoProfile -Command "$env:PROMPT_TEXT.Length"`) do set "PROMPT_CHARS=%%C"

rem --- installed-model list (so absent models are skipped, not faked) --------
set "INSTALLED_FILE=%TEMP%\ollama-installed-%RANDOM%%RANDOM%.txt"
set "CHECK_INSTALLED=1"
set "PS_LIST=$t=Invoke-RestMethod -Uri 'http://127.0.0.1:11434/api/tags' -TimeoutSec 20;$n=$t.models | ForEach-Object { $_.name -replace ':latest$','' };[IO.File]::WriteAllLines($env:INSTALLED_FILE,[string[]]$n,[Text.UTF8Encoding]::new($false))"
powershell -NoProfile -ExecutionPolicy Bypass -Command "%PS_LIST%" >nul 2>&1
if not exist "%INSTALLED_FILE%" set "CHECK_INSTALLED="

rem --- is one model still resident? (after the unload request) --------------
set "PS_RESIDENT=$w=$env:MODEL_NAME; try { $ps=Invoke-RestMethod -Uri 'http://127.0.0.1:11434/api/ps' -TimeoutSec 10; $e=$ps.models | Where-Object { ($_.name -replace ':latest$','') -eq ($w -replace ':latest$','') } | Select-Object -First 1; if ($e) { 'yes' } else { 'no' } } catch { 'unknown' }"

rem --- CSV header -------------------------------------------------------------
set "PS_HEADER=$h='run_index,timestamp,model,prompt,prompt_chars,exit_code,verbose_total_duration_s,verbose_load_duration_s,verbose_prompt_eval_count,verbose_prompt_eval_duration_s,verbose_prompt_eval_rate,verbose_eval_count,verbose_eval_duration_s,verbose_eval_rate,ps_running,ps_size_bytes,ps_size_vram_bytes,ps_processor_derived,ps_context_length,ps_runner,ps_expires_at,ps_parent_model,ps_parameter_size,ps_quantization,output_chars,output_path,notes';[IO.File]::WriteAllText($env:CSV_FILE,$h+[char]13+[char]10,[Text.UTF8Encoding]::new($true))"
powershell -NoProfile -ExecutionPolicy Bypass -Command "%PS_HEADER%"

rem --- per-model parsing (ANSI strip, timings, ps lookup, CSV append) ---------
set "PS_ROW=$raw=[IO.File]::ReadAllText($env:RAW_FILE);"
set "PS_ROW=%PS_ROW%$raw=$raw -replace '\x1B(?:\[[0-?]*[ -/]*[@-~]|\].*?(?:\x07|\x1B\\)|[@-_])','';"
set "PS_ROW=%PS_ROW%$raw=$raw -replace [char]13,'';"
set "PS_ROW=%PS_ROW%$raw=$raw -replace '[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]','';"
set "PS_ROW=%PS_ROW%$raw=$raw -replace '[\u2800-\u28FF]','';"
set "PS_ROW=%PS_ROW%$lines=(($raw -split [char]10 | ForEach-Object { $_.Trim() }) -join [char]10);"
set "PS_ROW=%PS_ROW%[IO.File]::WriteAllText($env:OUT_FILE,$lines,[Text.UTF8Encoding]::new($false));"
set "PS_ROW=%PS_ROW%$f={param($t,$l) $m=[regex]::Match($t,'(?m)^\s*'+[regex]::Escape($l)+':\s*([^\n]+)'); if($m.Success){$m.Groups[1].Value.Trim()}else{''}};"
set "PS_ROW=%PS_ROW%$num={param($v) if($v -match '([\d.]+)'){[double]$matches[1]}else{''}};"
set "PS_ROW=%PS_ROW%$sec={param($v) $t=0.0; if($v -match '(\d+(?:\.\d+)?)\s*m(?!s)'){$t=[double]$matches[1]*60}; if($v -match '(\d+(?:\.\d+)?)\s*(ms|s)'){ $x=[double]$matches[1]; if($matches[2] -eq 'ms'){$t=$t+$x/1000}else{$t=$t+$x} }; if($t -gt 0){[math]::Round($t,6)}else{''} };"
set "PS_ROW=%PS_ROW%$totalSec=& $sec (& $f $lines 'total duration');"
set "PS_ROW=%PS_ROW%$loadSec=& $sec (& $f $lines 'load duration');"
set "PS_ROW=%PS_ROW%$pCount=& $num (& $f $lines 'prompt eval count');"
set "PS_ROW=%PS_ROW%$pDurSec=& $sec (& $f $lines 'prompt eval duration');"
set "PS_ROW=%PS_ROW%$pRate=& $num (& $f $lines 'prompt eval rate');"
set "PS_ROW=%PS_ROW%$eCount=& $num (& $f $lines 'eval count');"
set "PS_ROW=%PS_ROW%$eDurSec=& $sec (& $f $lines 'eval duration');"
set "PS_ROW=%PS_ROW%$eRate=& $num (& $f $lines 'eval rate');"
set "PS_ROW=%PS_ROW%$e=$null; try { $ps=Invoke-RestMethod -Uri 'http://127.0.0.1:11434/api/ps' -TimeoutSec 20; $want=$env:MODEL_NAME; $e=$ps.models | Where-Object { $_.name -eq $want -or $_.name -eq ($want+':latest') -or ($_.name -replace ':latest$','') -eq ($want -replace ':latest$','') } | Select-Object -First 1 } catch { };"
set "PS_ROW=%PS_ROW%$pc=[char]37; $proc=''; if($e){ if($e.size_vram -eq 0){$proc='100'+$pc+' CPU'} elseif($e.size_vram -ge $e.size){$proc='100'+$pc+' GPU'} else {$proc=[string][math]::Round(100*$e.size_vram/$e.size)+$pc+' GPU'} };"
set "PS_ROW=%PS_ROW%$q={param($v) if($null -eq $v){$s=''}elseif($v -is [double]){$s=$v.ToString([Globalization.CultureInfo]::InvariantCulture)}else{$s=[string]$v}; $d=[string][char]34; if($s -match '['+[char]34+[char]13+[char]10+',]'){$d+$s.Replace($d,$d+$d)+$d}else{$s}};"
set "PS_ROW=%PS_ROW%$vals=@([int]$env:RUN_INDEX,(Get-Date).ToString('yyyy-MM-ddTHH:mm:ssK'),$env:MODEL_NAME,$env:PROMPT_TEXT,$env:PROMPT_CHARS,$env:EXIT_CODE,$totalSec,$loadSec,$pCount,$pDurSec,$pRate,$eCount,$eDurSec,$eRate,$(if($e){'yes'}else{'no'}),$(if($e){$e.size}else{''}),$(if($e){$e.size_vram}else{''}),$proc,$(if($e){$e.context_length}else{''}),$(if($e){$e.runner}else{''}),$(if($e){$e.expires_at}else{''}),$(if($e){$e.details.parent_model}else{''}),$(if($e){$e.details.parameter_size}else{''}),$(if($e){$e.details.quantization_level}else{''}),$lines.Length,$env:OUT_FILE,$env:NOTES);"
set "PS_ROW=%PS_ROW%$row=($vals | ForEach-Object { & $q $_ }) -join ',';"
set "PS_ROW=%PS_ROW%[IO.File]::AppendAllText($env:CSV_FILE,$row+[char]13+[char]10,[Text.UTF8Encoding]::new($false))"

echo.
echo Prompt : %PROMPT_TEXT%
echo CSV    : %CSV_FILE%
echo Output : %OUT_DIR%
echo.

if defined MODELS_OVERRIDE (
    for %%M in (%MODELS_OVERRIDE%) do call :run %%M
) else (
    for %%M in (
        gpt-oss-safeguard:20b
        gpt-oss:20b
        qwen3:32b
        qwen3:30b
        qwen3:14b
        qwen3:8b
        qwen3:4b
        qwen3:1.7b
        qwen3:0.6b
        qwen3-next:latest
        qwen3-coder-next:latest
        deepseek-r1:70b
        deepseek-r1:32b
        deepseek-r1:14b
        deepseek-r1:8b
        deepseek-r1:7b
        deepseek-r1:1.5b
        deepseek-coder-v2:16b
        mistral-medium-3.5:latest
        qwen3.5:122b
        qwen2.5-coder:32b
        qwen2.5-coder:14b
        qwen2.5-coder:7b
        qwen2.5-coder:3b
        qwen2.5-coder:1.5b
        qwen2.5-coder:0.5b
        nemotron-3.5-super:latest
        qwen3.5:9b
        qwen3.5:4b
        qwen3.5:2b
        qwen3.5:0.8b
        gemma4:12b
        gemma4:e4b
        gemma4:e2b
        lfm2.5:24b
        lfm2.5:8b
        ornith:9b
        ornith-1.5:122b
        qwen3.8:latest
        nemotron-3.5-bolt:latest
        flint:latest
        lfm3:latest
        gpt-oss-safeguard:120b
        gpt-oss:120b
        starcoder:15b
        starcoder:7b
        starcoder:3b
        starcoder:1b
        starcoder2:15b
        starcoder:7b
        starcoder:3b
        laguna-xs.2:latest
        laguna-xs-2.1:latest
        laguna-s-2.1:latest
        nemotron-cascade-2:latest
        nemotron3:latest
        nemotron-3.5-lightning:latest
        nemotron-3.5-bolt:latest
        nemotron3:latest
        granite4.1:8b
        granite4.1:3b
        granite4.1:30b
        lfm2.5-thinking:latest
        glm-4.7-flash:latest
        qwen3.6:35b
        qwen3.6:27b
        qwen3.5:35b
        qwen3.5:27b
        qwen3.5:9b
        qwen3.5:4b
        qwen3.5:2b
        qwen3.5:0.8b
        north-mini-code-1.0:latest
        nemotron-3.5-bolt:latest
        nemotron-3.5-bolt:latest
        lfm2.5:24b
        lfm2.5:8b
        granite4.2:8b
        granite4.2:3b
        granite4.2:30b
        muse-glimmer:latest
        ornith:35b
        ornith:9b
        ornith-1.5:35b
        ornith-1.5:9b
        qwen3.8:latest
        nimble:latest
        bonsai-2:2b
        bonsai-2:4b
        bonsai-2:9b
        bonsai-2:27b
        qwen3.8
        lfm3
        mimo-v2.6
        ripple-preview
        inkling-2-mini
    ) do call :run %%M
)

> "%DONE_FILE%" (
    echo ALL MODELS COMPLETE
    echo Prompt: %PROMPT_TEXT%
    echo Spreadsheet: %CSV_FILE%
    echo Models attempted: %RUN_INDEX%
    echo Failed runs: %FAILED_COUNT%
    echo Skipped, not installed: %SKIPPED_COUNT%
    echo Still resident after unload: %UNLOAD_FAILS%
    echo Output folder: %OUT_DIR%
    echo Failed list: %FAILED_FILE%
)

echo.
echo ALL_DONE
echo Spreadsheet : %CSV_FILE%
echo Done marker : %DONE_FILE%
echo Rows        : %RUN_INDEX%
echo Failed      : %FAILED_COUNT%
echo Skipped     : %SKIPPED_COUNT%
echo Still loaded: %UNLOAD_FAILS%
if exist "%FAILED_FILE%" echo Failed list : %FAILED_FILE%

if "%FAILED_COUNT%"=="0" (
    endlocal
    exit /b 0
)
endlocal
exit /b 1

rem ===========================================================================
:run
set /a RUN_INDEX+=1
set "MODEL=%~1"
set "MODEL_NAME=%MODEL%"
set "MODEL_NORM=%MODEL%"
if /i "%MODEL_NORM:~-7%"==":latest" set "MODEL_NORM=%MODEL_NORM:~0,-7%"
set "MODEL_SAFE=%MODEL::=_%"
set "MODEL_SAFE=%MODEL_SAFE:/=_%"
set "OUT_FILE=%OUT_DIR%\%RUN_INDEX%-%MODEL_SAFE%.txt"
set "NOTES="
set "EXIT_CODE="
> "%RAW_FILE%" type nul

if defined CHECK_INSTALLED (
    findstr /x /i /c:"%MODEL_NORM%" "%INSTALLED_FILE%" >nul 2>&1
    if errorlevel 1 (
        set /a SKIPPED_COUNT+=1
        set "NOTES=MODEL_NOT_INSTALLED"
        >> "%FAILED_FILE%" echo %MODEL%  [not installed]
        echo [%RUN_INDEX%] %MODEL% - not installed, row recorded
        powershell -NoProfile -ExecutionPolicy Bypass -Command "%PS_ROW%" >nul 2>&1
        exit /b 0
    )
)

echo [%RUN_INDEX%] %MODEL% ...
ollama run "%MODEL%" --verbose --nowordwrap "%PROMPT_TEXT%" >> "%RAW_FILE%" 2>&1
set "OLLAMA_RC=%ERRORLEVEL%"
set "EXIT_CODE=%OLLAMA_RC%"
>> "%RAW_FILE%" echo.
ollama ps >> "%RAW_FILE%" 2>&1

if not "%EXIT_CODE%"=="0" (
    set /a FAILED_COUNT+=1
    set "NOTES=OLLAMA_RUN_FAILED"
    >> "%FAILED_FILE%" echo %MODEL%  [exit %EXIT_CODE%]
    echo     failed with exit code %EXIT_CODE%
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "%PS_ROW%"
if errorlevel 1 echo     warning: could not parse/record this row

rem --- unload so the next model gets the whole machine ----------------------
rem The CSV row above already captured `ollama ps` while the model was loaded.
call :unload "%MODEL%"
if "%RESIDENT%"=="yes" (
    set /a UNLOAD_FAILS+=1
    >> "%FAILED_FILE%" echo %MODEL%  [still resident after unload]
    echo     warning: still resident after unload
)
exit /b 0

rem ===========================================================================
:unload
rem Ask Ollama to drop %~1, then poll /api/ps until it is really gone.
set "RESIDENT=no"
ollama stop "%~1" >nul 2>&1
set /a UTRIES=0
:unload_wait
powershell -NoProfile -ExecutionPolicy Bypass -Command "%PS_RESIDENT%" > "%RES_FILE%" 2>&1
set "RESIDENT=unknown"
set "RESEEN="
for /f "usebackq delims=" %%R in ("%RES_FILE%") do if not defined RESEEN (set "RESIDENT=%%R" & set "RESEEN=1")
if /i "%RESIDENT%"=="no" exit /b 0
set /a UTRIES+=1
if %UTRIES% GEQ 30 goto :unload_stuck
ping -n 1 -w 500 127.0.0.1 >nul
goto :unload_wait

:unload_stuck
set "RESIDENT=yes"
exit /b 1
