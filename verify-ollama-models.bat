@echo off
rem ===========================================================================
rem  verify-ollama-models.bat
rem
rem  Windows launcher for verify-ollama-models.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script load-tests every installed Ollama model and writes the ones
rem  that do not load to models-that-dont-load.txt. Failed models are retried
rem  (--retries) because a busy system can make a healthy model look broken.

rem  Models that answer HTTP 400 (e.g. cannot generate) are uninstalled by
rem  default; pass --keep-400 to leave them installed.
rem
rem  Examples:
rem    verify-ollama-models.bat
rem    verify-ollama-models.bat --retries 2 --retry-delay 10
rem    verify-ollama-models.bat --dry-run
rem ===========================================================================
setlocal

if not exist "%~dp0verify-ollama-models.py" (
  echo Missing script: %~dp0verify-ollama-models.py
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

%PY% "%~dp0verify-ollama-models.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
