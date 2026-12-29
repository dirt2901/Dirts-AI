@echo off
setlocal
cd /d "%~dp0"
set "MF_STEP5_BAT=%~f0"

if defined MF_NO_ELEVATE goto :run

fltmc >nul 2>&1
if not errorlevel 1 goto :run

echo Requesting administrator permission for device details and optional driver installation...
echo (If you decline UAC, the script still writes a report but cannot install drivers.)
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "try { $q=[char]34; $a='/c ' + $q + $q + $env:MF_STEP5_BAT + $q + $q; Start-Process -FilePath 'cmd.exe' -Verb RunAs -ArgumentList $a -ErrorAction Stop; exit 0 } catch { exit 1 }"
if not errorlevel 1 exit /b
echo Continuing without administrator rights...

:run
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0step-5-wifi-bluetooth.ps1" %*
echo.
echo Done. The report Step-5-driver-report-*.txt is in this folder.
pause
endlocal
