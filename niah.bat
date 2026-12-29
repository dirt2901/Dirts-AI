@echo off
rem ===========================================================================
rem  niah.bat - Windows launcher for niah.py
rem
rem  Scans this computer, reports problems and recommendations, and offers
rem  fixes. Every automatic fix is first rehearsed in a temp folder named
rem  "niah" before anything is changed. Flags after the file name are forwarded.
rem
rem  Examples:
rem    niah.bat
rem    niah.bat --dry-run
rem    niah.bat --report report.txt
rem    niah.bat --apply clean-temp
rem ===========================================================================
setlocal

if not exist "%~dp0niah.py" (
  echo Missing script: %~dp0niah.py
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

%PY% "%~dp0niah.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
