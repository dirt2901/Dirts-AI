@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title AI-Eval installer

if not exist "%~dp0install-ai-eval.ps1" (
    echo ERROR: install-ai-eval.ps1 was not found next to this batch file.
    pause
    exit /b 1
)

rem Elevation is required for the full dependency check (Hyper-V feature / VMs).
rem -CheckOnly and -PortableOnly can still be run from an elevated shell; this
rem launcher requests Administrator for the complete installer.
net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting Administrator privileges for install-ai-eval...
    if "%~1"=="" (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    ) else (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -ArgumentList '%*'"
    )
    exit /b
)

echo Running AI-Eval dependency installer. It will ask permission before installing anything.
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-ai-eval.ps1" %*
set "RC=%ERRORLEVEL%"
echo.
if "%RC%"=="0" (
    echo AI-EVAL INSTALLER: dependencies ready.
) else if "%RC%"=="2" (
    echo AI-EVAL INSTALLER: REBOOT REQUIRED before Hyper-V VMs can run.
) else (
    echo AI-EVAL INSTALLER: finished with issues, exit code %RC%.
)
echo.
echo Portable copy default location: Z:\AI-Eval
pause
exit /b %RC%
