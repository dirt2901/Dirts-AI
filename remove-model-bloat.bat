@echo off
rem ===========================================================================
rem  remove-model-bloat.bat  <boundary>
rem
rem  Windows launcher for remove-model-bloat.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script asks for a parameter boundary (7b = 7 billion, 500m = million),
rem  lists the installed models larger than it, and removes them after you
rem  confirm. Size comes from Ollama, then from catalogs/ollama-models.csv; a
rem  model whose size is unknown is kept.
rem
rem  Examples:
rem    remove-model-bloat.bat
rem    remove-model-bloat.bat 7b
rem    remove-model-bloat.bat 7b --dry-run
rem ===========================================================================
setlocal

if not exist "%~dp0remove-model-bloat.py" (
  echo Missing script: %~dp0remove-model-bloat.py
  set "CODE=1"
  goto :finish
)

set "PY="
py -3 -c "import sys" >nul 2>&1
if not errorlevel 1 set "PY=py -3"
if not defined PY (
  python -c "import sys" >nul 2>&1
  if not errorlevel 1 set "PY=python"
)
if not defined PY (
  echo Python 3 not found on PATH. Install it from https://python.org and try again.
  set "CODE=1"
  goto :finish
)

%PY% "%~dp0remove-model-bloat.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
