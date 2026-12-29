@echo off
setlocal
cd /d "%~dp0"
title NIAH installer VM test

rem Self-elevate to Administrator (Hyper-V and firewall cmdlets need it).
net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting Administrator privileges for the NIAH VM test...
    if "%~1"=="" (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    ) else (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -ArgumentList '%*'"
    )
    exit /b
)

if not exist "%~dp0test.ps1" (
    echo ERROR: test.ps1 was not found next to this batch file.
    pause
    exit /b 1
)

echo Running "%~dp0test.ps1" as Administrator...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0test.ps1" %*
set "RC=%ERRORLEVEL%"
echo.
echo NIAH installer VM test finished with exit code %RC%.
pause
exit /b %RC%
