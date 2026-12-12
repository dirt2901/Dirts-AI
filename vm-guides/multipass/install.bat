@echo off
setlocal EnableExtensions
title Install Multipass
chcp 437 >nul

echo ============================================================
echo  MULTIPASS INSTALLER
echo  Machine: Windows 11 Pro 26H2 (build 26300)
echo ============================================================
echo.
echo Multipass runs Ubuntu virtual machines with one command. On Windows it uses
echo the Hyper-V backend, so the Hyper-V feature must be enabled or Multipass will
echo install and then fail to launch anything.
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo Administrator rights are required. Re-launching elevated...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).Caption"') do set "OSNAME=%%A"
echo Detected: %OSNAME%
echo %OSNAME% | findstr /i "Pro Enterprise Education" >nul
if errorlevel 1 (
    echo.
    echo [!] The Hyper-V backend needs Pro or higher. Home is not supported.
    pause
    exit /b 1
)

echo.
echo Hyper-V feature state:
dism /online /get-featureinfo /featurename:Microsoft-Hyper-V-All | findstr /i "State"
echo.
choice /c YN /m "Enable Hyper-V now if it is not already enabled"
if errorlevel 2 goto :install
dism /online /enable-feature /featurename:Microsoft-Hyper-V-All /all /norestart
echo Hyper-V enabled (reboot required).

:install
echo.
echo Installing Multipass...
where winget >nul 2>&1
if errorlevel 1 goto :manual
winget install --id Canonical.Multipass -e --accept-package-agreements --accept-source-agreements
if errorlevel 1 goto :manual
goto :done

:manual
echo winget failed. Download from https://multipass.run/install
start "" "https://multipass.run/install"
pause
exit /b 1

:done
echo.
echo Done. REBOOT if Hyper-V was just enabled, then open a NEW terminal and try:
echo    multipass launch 24.04 --name dev --memory 4G --cpus 2 --disk 20G
echo    multipass list
echo    multipass shell dev
echo.
pause
exit /b 0
