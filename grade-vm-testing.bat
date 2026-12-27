@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title grade-vm-testing full run

net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting Administrator privileges for grade-vm-testing...
    if "%~1"=="" (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    ) else (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -ArgumentList '%*'"
    )
    exit /b
)

if not exist "%~dp0grade-vm-testing.ps1" (
    echo ERROR: grade-vm-testing.ps1 was not found next to this batch file.
    pause
    exit /b 1
)

echo Running full grade-vm-testing.ps1 -Mode Run as Administrator...
echo (Extra arguments are passed through, e.g. -SkipGradeUpdate.)
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0grade-vm-testing.ps1" -Mode Run %*
set "RC=%ERRORLEVEL%"
echo.
echo grade-vm-testing full run finished with exit code %RC%.
pause
exit /b %RC%
