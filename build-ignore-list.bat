@echo off
rem ===========================================================================
rem  build-ignore-list.bat
rem
rem  Windows launcher for build-ignore-list.py. It finds a Python 3 interpreter
rem  and runs the script from this folder. Flags you pass after the file name
rem  are forwarded.
rem
rem  The script writes ignore-models.txt from the models Ollama already has
rem  (installed plus loaded) and the weeded models that cannot chat, so
rem  update-ollama-models.py stops reporting them as missing.
rem
rem  Examples:
rem    build-ignore-list.bat
rem    build-ignore-list.bat --dry-run
rem ===========================================================================
setlocal

if not exist "%~dp0build-ignore-list.py" (
  echo Missing script: %~dp0build-ignore-list.py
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

%PY% "%~dp0build-ignore-list.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
