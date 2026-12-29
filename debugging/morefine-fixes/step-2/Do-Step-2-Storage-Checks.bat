@echo off
setlocal
cd /d "%~dp0"
set "MF_STEP2_BAT=%~f0"

if defined MF_NO_ELEVATE goto :run

fltmc >nul 2>&1
if not errorlevel 1 goto :run

echo Requesting administrator permission for storage/BIOS/power checks and optional ASPM change...
echo (If you decline UAC, the report still runs but firmware/reliability info and ASPM change may be unavailable.)
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "try { $q=[char]34; $a='/c ' + $q + $q + $env:MF_STEP2_BAT + $q + $q; Start-Process -FilePath 'cmd.exe' -Verb RunAs -ArgumentList $a -ErrorAction Stop; exit 0 } catch { exit 1 }"
if not errorlevel 1 exit /b
echo Continuing without administrator rights...

:run
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0do-step-2-storage-checks.ps1" %*
echo.
echo Done. The report Step-2-storage-report-*.txt is in this folder.
pause
endlocal
