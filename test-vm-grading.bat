@echo off
setlocal
cd /d "%~dp0"
title test-vm-grading

rem Self-elevate to Administrator; if already elevated, run the debug script.
net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting Administrator privileges for test-vm-grading...
    if "%~1"=="" (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    ) else (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -ArgumentList '%*'"
    )
    exit /b
)

if not exist "%~dp0test-vm-grading.ps1" (
    echo ERROR: test-vm-grading.ps1 was not found next to this batch file.
    pause
    exit /b 1
)

echo Running %~dp0test-vm-grading.ps1 as Administrator...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0test-vm-grading.ps1" %*
set "RC=%ERRORLEVEL%"
echo.
echo Debug run finished with exit code %RC%.
pause
exit /b %RC%
