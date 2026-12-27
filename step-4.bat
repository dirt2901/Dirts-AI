@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title step-4 guest bootstrap commands
set "ROOT=%~dp0http-server"
set "INFO=%ROOT%\.server-info.txt"
set "CMDFILE=%~dp0step-4-commands.txt"
set "PORT=8765"

echo ============================================================
echo Step 4 - Build short guest bootstrap commands
echo ============================================================
echo.

set "HOSTIP="
if exist "%INFO%" (
    for /f "tokens=1" %%A in ('type "%INFO%"') do set "HOSTIP=%%A"
)
if not defined HOSTIP (
    for /f "usebackq delims=" %%A in (`powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$h = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceAlias -like '*Default Switch*' -and $_.IPAddress -notlike '169.254.*' } | Select-Object -First 1; if ($h) { [Console]::Write($h.IPAddress) }"`) do set "HOSTIP=%%A"
)
if not defined HOSTIP (
    echo ERROR: Could not find the host Default Switch IPv4 address.
    echo Run step-1.bat or start step-3.bat first.
    pause
    exit /b 1
)

if not exist "%ROOT%" mkdir "%ROOT%"

rem Create placeholder boot scripts only if real ones do not exist yet.
if not exist "%ROOT%\boot.ps1" (
    > "%ROOT%\boot.ps1" echo Write-Host 'STEP4_BOOT_PS1_OK http://%HOSTIP%:%PORT%/'
)
if not exist "%ROOT%\boot.sh" (
    > "%ROOT%\boot.sh" echo #!/bin/sh
    >> "%ROOT%\boot.sh" echo echo "STEP4_BOOT_SH_OK http://%HOSTIP%:%PORT%/"
)

(
    echo # Step 4 - short guest bootstrap commands
    echo # Host Default Switch IP: %HOSTIP%
    echo # Start step-3.bat first, keep its server window open.
    echo.
    echo ## Win11 PowerShell
    echo iex ^(iwr http://%HOSTIP%:%PORT%/boot.ps1 -UseBasicParsing^).Content
    echo.
    echo ## Linux terminal
    echo ^(wget -qO- http://%HOSTIP%:%PORT%/boot.sh ^|^| curl -fsS http://%HOSTIP%:%PORT%/boot.sh^) ^| sh
    echo # fallback: curl -fsS http://%HOSTIP%:%PORT%/boot.sh ^| sh
    echo.
    echo ## GhostBSD terminal
    echo fetch -q -o - http://%HOSTIP%:%PORT%/boot.sh ^| sh
) > "%CMDFILE%"

echo Host IP: %HOSTIP%
echo Commands saved to: %CMDFILE%
echo Placeholder boot scripts: %ROOT%\boot.ps1 and %ROOT%\boot.sh
echo (Placeholders are created only when missing; real Step-5 scripts are not overwritten.)
echo.
echo ---- Win11 PowerShell ----
echo iex (iwr http://%HOSTIP%:%PORT%/boot.ps1 -UseBasicParsing).Content
echo.
echo ---- Linux terminal ----
echo ^(wget -qO- http://%HOSTIP%:%PORT%/boot.sh ^|^| curl -fsS http://%HOSTIP%:%PORT%/boot.sh^) ^| sh
echo.
echo ---- GhostBSD terminal ----
echo fetch -q -o - http://%HOSTIP%:%PORT%/boot.sh ^| sh
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "try { $r = Invoke-WebRequest -UseBasicParsing -Uri 'http://%HOSTIP%:%PORT%/health' -TimeoutSec 2; Write-Host ('Step-3 server check: ' + $r.Content.Trim()) } catch { Write-Host 'Step-3 server check: NOT RUNNING - start step-3.bat in another admin window.' }"
echo.
pause
exit /b 0
