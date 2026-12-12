@echo off
setlocal EnableExtensions
title Install HashiCorp Vagrant
chcp 437 >nul

echo ============================================================
echo  VAGRANT INSTALLER
echo  Machine: Windows 11 Pro 26H2 (build 26300)
echo ============================================================
echo.
echo Vagrant is not a hypervisor. It is a wrapper that drives one. On this machine it
echo will drive either Hyper-V or VirtualBox, which means it inherits whichever
echo acceleration problem that provider has.
echo.
echo This script installs Vagrant only. It will NOT pick a provider for you.
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo Administrator rights are required. Re-launching elevated...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo Checking for providers already installed...
set "HAVEHV=no"
set "HAVEVB=no"
dism /online /get-featureinfo /featurename:Microsoft-Hyper-V-All | findstr /i "State : Enabled" >nul && set "HAVEHV=yes"
if exist "%ProgramFiles%\Oracle\VirtualBox\VBoxManage.exe" set "HAVEVB=yes"
echo   Hyper-V feature enabled : %HAVEHV%
echo   VirtualBox installed    : %HAVEVB%
if "%HAVEHV%%HAVEVB%"=="nono" (
    echo.
    echo [!] No provider found. Vagrant will install but "vagrant up" will fail.
    echo     Enable Hyper-V ^(vm-guides\hyper-v^) or install VirtualBox first.
    echo.
)

echo.
echo Installing Vagrant...
where winget >nul 2>&1
if errorlevel 1 goto :manual
winget install --id HashiCorp.Vagrant -e --accept-package-agreements --accept-source-agreements
if errorlevel 1 goto :manual
goto :done

:manual
echo winget failed. Download from https://developer.hashicorp.com/vagrant/install
start "" "https://developer.hashicorp.com/vagrant/install"
pause
exit /b 1

:done
echo.
echo Done. Open a NEW terminal, then:
echo    vagrant --version
echo    vagrant box list
echo.
echo Read steps-to-install.txt before creating a project - the provider choice
echo matters more than the install.
pause
exit /b 0
