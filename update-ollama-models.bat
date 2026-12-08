@echo off
rem ===========================================================================
rem  update-ollama-models.bat
rem
rem  Windows launcher for update-ollama-models.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded, so "update-ollama-models.bat --limit 5" works.
rem
rem  The script scrapes ollama.com for the model catalog, compares it with the
rem  models installed on this machine (read from the local Ollama server), and
rem  writes a CSV of what you do not have yet.
rem ===========================================================================
setlocal

if not exist "%~dp0update-ollama-models.py" (
  echo Missing script: %~dp0update-ollama-models.py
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

%PY% "%~dp0update-ollama-models.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
pause
exit /b %CODE%
