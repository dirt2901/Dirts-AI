@echo off
rem ===========================================================================
rem  load-ollama-new-models.bat
rem
rem  Windows launcher for load-ollama-new-models.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script pulls every model in models-to-install.txt, checks that it is
rem  installed and loads, and records the ones that work in
rem  new-models-installed.txt.
rem
rem  Example:
rem    load-ollama-new-models.bat --yes
rem ===========================================================================
setlocal

if not exist "%~dp0load-ollama-new-models.py" (
  echo Missing script: %~dp0load-ollama-new-models.py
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

%PY% "%~dp0load-ollama-new-models.py" %*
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
