@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title verify steps 1-5

net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting Administrator privileges for full steps 1-5 verification...
    powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0verify-steps-1-5.ps1"
set "RC=%ERRORLEVEL%"
echo.
if "%RC%"=="0" (
    echo VERIFY STEPS 1-5: ALL CHECKS PASSED
) else if "%RC%"=="2" (
    echo VERIFY STEPS 1-5: PASSED WITH SKIPPED CHECKS
) else (
    echo VERIFY STEPS 1-5: FAILED
)
pause
exit /b %RC%
