@echo off
rem ===========================================================================
rem  update-model-lists.bat
rem
rem  Windows launcher for update-model-lists.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script appends the models in new-models-loaded.txt to
rem  models-large.txt (all of them), models-small.txt (under 17B) and
rem  models-tiny.txt (under 10B), then prunes all three lists against the
rem  models installed in Ollama (removing any not installed).
rem
rem  Examples:
rem    update-model-lists.bat
rem    update-model-lists.bat --dry-run
rem ===========================================================================
setlocal

if not exist "%~dp0update-model-lists.py" (
  echo Missing script: %~dp0update-model-lists.py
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

%PY% "%~dp0update-model-lists.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
