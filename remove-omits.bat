@echo off
rem ===========================================================================
rem  remove-omits.bat
rem
rem  Windows launcher for remove-low-scoring-models.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script reads grading.txt, lists every model scoring below 70 into
rem  omit-models.txt, then asks what to remove:
rem      [Enter]  nothing - write the list only
rem      low      - uninstall everything below 70 (asks y/N)
rem      all      - that plus every model with no usable answer (asks y/N)
rem
rem  grading.txt is copied next to this file when it is missing, and refreshed when the
rem  copy in the results worktree is newer, so this whole folder can be moved to another
rem  machine and still work.
rem
rem  Examples:
rem    remove-omits.bat                          (interactive; Enter removes nothing)
rem    remove-omits.bat --threshold 60
rem    remove-omits.bat --remove                 (asks y/N before deleting)
rem    remove-omits.bat --remove --yes
rem    remove-omits.bat --include-ungraded --remove
rem ===========================================================================
setlocal

if not exist "%~dp0remove-low-scoring-models.py" (
  echo Missing script: %~dp0remove-low-scoring-models.py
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

%PY% "%~dp0remove-low-scoring-models.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)

rem Keep the window open when the script was started by double-clicking, otherwise the
rem message flashes past and the tool looks like it did nothing. Set NO_PAUSE=1 to skip.
if "%NO_PAUSE%"=="" (
  echo %cmdcmdline% | find /i "%~nx0" >nul
  if not errorlevel 1 pause
)
exit /b %CODE%
