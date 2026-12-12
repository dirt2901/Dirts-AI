@echo off
setlocal EnableExtensions
title Install Docker Desktop + WSL2
chcp 437 >nul

echo ============================================================
echo  DOCKER DESKTOP INSTALLER (WSL2 backend)
echo  Machine: Windows 11 Pro 26H2 (build 26300), Ryzen 9 7940HS
echo ============================================================
echo.
echo This is not a hypervisor - it is containers on a hidden Linux VM. It is included
echo because W11-vm.txt lists it, and because it is the thing that quietly turns the
echo Microsoft hypervisor on and changes how every other VM tool performs.
echo.
echo This script enables WSL + Virtual Machine Platform, installs Docker Desktop,
echo and does NOT reboot for you.
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo Administrator rights are required. Re-launching elevated...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ------------------------------------------------------------
echo STEP 1: WSL and Virtual Machine Platform
echo ------------------------------------------------------------
dism /online /get-featureinfo /featurename:Microsoft-Windows-Subsystem-Linux | findstr /i "State"
dism /online /get-featureinfo /featurename:VirtualMachinePlatform | findstr /i "State"
echo.
choice /c YN /m "Enable WSL and Virtual Machine Platform"
if errorlevel 2 goto :docker

dism /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
dism /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
echo.
echo Enabling. A REBOOT IS REQUIRED before Docker will start.

:docker
echo.
echo ------------------------------------------------------------
echo STEP 2: Docker Desktop
echo ------------------------------------------------------------
where winget >nul 2>&1
if errorlevel 1 goto :manual

winget install --id Docker.DockerDesktop -e --accept-package-agreements --accept-source-agreements
if errorlevel 1 goto :manual
goto :done

:manual
echo winget failed. Download from https://www.docker.com/products/docker-desktop/
start "" "https://www.docker.com/products/docker-desktop/"
pause
exit /b 1

:done
echo.
echo Done. REBOOT NOW, then launch Docker Desktop and let it finish its setup.
echo.
echo Verify afterwards:
echo    wsl --status
echo    wsl --list --verbose
echo    docker version
echo    docker run --rm hello-world
echo.
echo Note: Docker Desktop is licensed for personal use, small business, education and
echo non-commercial open source. Larger organisations need a paid subscription.
echo.
pause
exit /b 0
