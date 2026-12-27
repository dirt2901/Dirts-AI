@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title step-2 restricted HTTP server
set "RULE=VM-Grading-HTTP-8765"
set "PORT=8765"
set "ROOT=%~dp0http-server"
set "INFO=%ROOT%\.server-info.txt"

rem Self-elevate because Windows Firewall rule changes need Administrator.
net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting Administrator privileges for step-2...
    if "%~1"=="" (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    ) else (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -ArgumentList '%*'"
    )
    exit /b
)

if /i "%~1"=="stop" goto stop_server

echo ============================================================
echo Step 2 - Restricted HTTP server on the Default Switch
echo ============================================================
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$h = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop | Where-Object { $_.InterfaceAlias -like '*Default Switch*' -and $_.IPAddress -notlike '169.254.*' } | Select-Object -First 1; if (-not $h) { Write-Host 'ERROR: No IPv4 address found on vEthernet (Default Switch).'; exit 1 }; $p = [int]$h.PrefixLength; $m = [uint32]0; if ($p -gt 0) { $m = [uint32]([uint64]4294967295 - ([uint64]4294967295 -shr $p)) }; $b = [System.Net.IPAddress]::Parse($h.IPAddress).GetAddressBytes(); [array]::Reverse($b); $n = [BitConverter]::ToUInt32($b, 0) -band $m; $nb = [BitConverter]::GetBytes([uint32]$n); [array]::Reverse($nb); $subnet = (New-Object System.Net.IPAddress(,$nb)).ToString() + '/' + $p; $ip = $h.IPAddress; $root = '%ROOT%'; New-Item -ItemType Directory -Path $root -Force | Out-Null; Set-Content -LiteralPath (Join-Path $root 'health') -Value 'ok' -Encoding ASCII; Set-Content -LiteralPath (Join-Path $root '.server-info.txt') -Value ($ip + ' ' + $subnet) -Encoding ASCII; Remove-NetFirewallRule -DisplayName 'VM-Grading-HTTP-8765' -ErrorAction SilentlyContinue; New-NetFirewallRule -DisplayName 'VM-Grading-HTTP-8765' -Direction Inbound -Protocol TCP -LocalPort 8765 -LocalAddress $ip -RemoteAddress $subnet -Action Allow | Out-Null; Write-Host ('Host IP    : ' + $ip); Write-Host ('Allowed net: ' + $subnet); Write-Host ('HTTP root  : ' + $root); Write-Host ('Health URL : http://' + $ip + ':' + 8765 + '/health'); exit 0"
if errorlevel 1 (
    echo Step 2 failed while discovering the host IP or creating the firewall rule.
    pause
    exit /b 1
)

for /f "tokens=1,2" %%A in ('type "%INFO%"') do (
    set "HOSTIP=%%A"
    set "SUBNET=%%B"
)
if not defined HOSTIP (
    echo ERROR: Could not read host IP from %INFO%.
    pause
    exit /b 1
)

echo.
echo Starting Python HTTP server bound only to %HOSTIP%:%PORT% ...
echo Keep this window open while testing. Press Ctrl+C to stop the server.
echo If Ctrl+C leaves the firewall rule behind, run: step-2.bat stop
echo.
set "PYTHONUNBUFFERED=1"
python -m http.server %PORT% --bind %HOSTIP% --directory "%ROOT%"
set "RC=%ERRORLEVEL%"
echo.
echo HTTP server stopped (exit code %RC%).

powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Remove-NetFirewallRule -DisplayName 'VM-Grading-HTTP-8765' -ErrorAction SilentlyContinue"
echo Firewall rule %RULE% removed.
pause
exit /b %RC%

:stop_server
echo Stopping any process listening on port %PORT% and removing firewall rule %RULE%...
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$c = @(Get-NetTCPConnection -LocalPort 8765 -State Listen -ErrorAction SilentlyContinue); if ($c.Count -eq 0) { Write-Host 'No listener found on port 8765.' } else { foreach ($x in $c) { try { Stop-Process -Id $x.OwningProcess -Force -ErrorAction Stop; Write-Host ('Stopped PID ' + $x.OwningProcess) } catch { Write-Host ('Could not stop PID ' + $x.OwningProcess + ': ' + $_.Exception.Message) } } }; Remove-NetFirewallRule -DisplayName 'VM-Grading-HTTP-8765' -ErrorAction SilentlyContinue; Write-Host 'Firewall rule removed.'; exit 0"
echo.
pause
exit /b 0
