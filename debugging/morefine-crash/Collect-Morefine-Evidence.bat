@echo off
setlocal
cd /d "%~dp0"
set "MF_EVIDENCE_BAT=%~f0"

if defined MF_NO_ELEVATE goto :run

fltmc >nul 2>&1
if not errorlevel 1 goto :run

echo Requesting administrator permission so crash dumps, LiveKernelReports and event logs can be read...
echo (If you decline the UAC prompt, the script still runs but may miss dumps or logs.)
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "try { $q=[char]34; $a='/c ' + $q + $q + $env:MF_EVIDENCE_BAT + $q + $q; Start-Process -FilePath 'cmd.exe' -Verb RunAs -ArgumentList $a -ErrorAction Stop; exit 0 } catch { exit 1 }"
if not errorlevel 1 exit /b
echo Continuing without administrator rights...

:run
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0collect-morefine-evidence.ps1" %*
echo.
echo Done. The evidence folder is next to this script (Morefine-evidence-YYYYMMDD-HHMMSS).
echo Copy that whole folder back to Chief, or tell Chief its path if it is on the shared drive.
pause
endlocal
