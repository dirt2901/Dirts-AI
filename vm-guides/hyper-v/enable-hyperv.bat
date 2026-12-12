@echo off
setlocal EnableExtensions
title Enable Hyper-V
chcp 437 >nul

echo ============================================================
echo   ENABLE HYPER-V
echo   Target: Windows 11 Pro / Enterprise / Education
echo   Machine: GEEKOM A7 Max, Ryzen 9 7940HS, build 26300
echo ============================================================
echo.
echo This script:
echo   1. checks it is running as administrator (re-launches itself if not)
echo   2. checks the Windows edition can host Hyper-V at all
echo   3. skips everything if Hyper-V is already enabled
echo   4. enables Microsoft-Hyper-V-All
echo   5. creates C:\ISOs for your installation media
echo.
echo It is safe to run more than once. It will NOT reboot your machine.
echo.

rem ------------------------------------------------------------------
rem  Elevation
rem ------------------------------------------------------------------
net session >nul 2>&1
if errorlevel 1 (
    echo Administrator rights required. Re-launching elevated...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)
echo Running elevated. OK.
echo.

rem ------------------------------------------------------------------
rem  Edition gate
rem ------------------------------------------------------------------
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).Caption"') do set "OSNAME=%%A"
echo Edition : %OSNAME%
echo %OSNAME% | findstr /i "Enterprise Education Pro" >nul
if errorlevel 1 goto :editionfail

rem ------------------------------------------------------------------
rem  Already enabled?
rem ------------------------------------------------------------------
powershell -NoProfile -Command "if((Get-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V-All).State -eq 'Enabled'){exit 0}else{exit 1}"
if not errorlevel 1 goto :already

echo Status  : Hyper-V is NOT enabled.
echo.
choice /c YN /m "Enable Hyper-V now"
if errorlevel 2 goto :cancel

echo.
echo Enabling Microsoft-Hyper-V-All. This takes one to two minutes...
dism /online /enable-feature /featurename:Microsoft-Hyper-V-All /all /norestart
set "RC=%errorlevel%"
echo DISM exit code: %RC%
if "%RC%"=="3010" goto :reboot
if "%RC%"=="0" goto :enabled
goto :failed

rem ------------------------------------------------------------------
rem  ISO folder
rem ------------------------------------------------------------------
:enabled
echo.
echo Hyper-V enabled.
goto :isofolder

:already
echo Status  : Hyper-V is ALREADY enabled. Nothing to do.
goto :isofolder

:isofolder
echo.
echo ------------------------------------------------------------
echo  Installation media folder
echo ------------------------------------------------------------
if not exist "C:\ISOs" (
    mkdir "C:\ISOs" >nul 2>&1
    if errorlevel 1 (
        echo [!] Could not create C:\ISOs - create it manually.
    ) else (
        echo Created C:\ISOs
    )
) else (
    echo C:\ISOs already exists.
)
powershell -NoProfile -Command "$d=Get-PSDrive C; 'Free space on C: {0:N1} GB' -f ($d.Free/1GB)"
echo Put your guest ISOs in: C:\ISOs
echo See where-to-put-isos.txt for the rules - this matters more than it sounds.
echo.
echo ------------------------------------------------------------
echo  Networking
echo ------------------------------------------------------------
powershell -NoProfile -Command "if (Get-Command Get-VMSwitch -ErrorAction SilentlyContinue) { $s = Get-VMSwitch -ErrorAction SilentlyContinue; if ($s) { 'Existing virtual switches:'; $s | ForEach-Object { '   ' + $_.Name + '  [' + $_.SwitchType + ']' } } else { 'No virtual switches defined.' } } else { 'Hyper-V module not loaded yet - reboot, then check with: Get-VMSwitch' }"
echo.
echo This script creates NO virtual switch and connects NO guest to the network.
echo New guests should be created with no network adapter (omit -SwitchName, or pick
echo "Not Connected" in the wizard). See networking-on-off.txt for how to turn a
echo guest's networking on after it is installed, and how to turn it off again.
echo.
echo ------------------------------------------------------------
echo  Next steps
echo ------------------------------------------------------------
echo   1. REBOOT if you just enabled Hyper-V ^(required^).
echo   2. Open "Hyper-V Manager" from the Start menu.
echo   3. Follow one of these, depending on the guest you want:
echo        guest-windows11.txt   Windows 11 x64
echo        guest-linux.txt       Ubuntu / Fedora / Debian
echo        guest-mac.txt         read this before asking - macOS cannot be a
echo                              Hyper-V guest, and the file explains why
echo.
echo   4. Verify Hyper-V later with:  Get-VM
echo.
pause
exit /b 0

rem ------------------------------------------------------------------
:editionfail
echo.
echo [!] STOP. This edition cannot install Hyper-V.
echo     Hyper-V requires Pro, Enterprise or Education. Home is blocked by design
echo     and there is no supported registry workaround.
echo     Use vm-guides\vmware-workstation-pro or vm-guides\virtualbox instead.
echo.
pause
exit /b 1

:reboot
echo.
echo Changes applied. A REBOOT IS REQUIRED before Hyper-V Manager will work.
echo Reboot when convenient, then re-run this script - it will confirm the state.
echo.
pause
exit /b 3010

:failed
echo.
echo [!] DISM failed with exit code %RC%.
echo     Run this by hand and read the output:
echo        dism /online /get-featureinfo /featurename:Microsoft-Hyper-V-All
echo     Common causes: pending reboot, Group Policy blocking optional features,
echo     or Windows Update holding a servicing operation.
echo.
pause
exit /b 1

:cancel
echo.
echo Cancelled. No changes made.
pause
exit /b 0
