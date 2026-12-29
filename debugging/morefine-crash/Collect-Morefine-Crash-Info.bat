@echo off
setlocal
cd /d "%~dp0"
set "MF_COLLECT_BAT=%~f0"

if defined MF_NO_ELEVATE goto :run

fltmc >nul 2>&1
if not errorlevel 1 goto :run

echo Requesting administrator permission so crash dumps and disk health can be read...
echo (If you decline the UAC prompt, the report still runs without administrator rights.)
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "try { $q=[char]34; $a='/c ' + $q + $q + $env:MF_COLLECT_BAT + $q + $q; Start-Process -FilePath 'cmd.exe' -Verb RunAs -ArgumentList $a -ErrorAction Stop; exit 0 } catch { exit 1 }"
if not errorlevel 1 exit /b
echo Continuing without administrator rights...

:run
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0collect-morefine-crash-info.ps1" %*
echo.
echo Done. Look for Morefine-crash-report-*.txt in this folder.
echo Copy that .txt file (and the Morefine-minidumps folder, if present) back to Chief.
pause
endlocal
