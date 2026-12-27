@echo off
setlocal
title step-1 Default Switch address
echo ============================================================
echo Step 1 - Find the host Default Switch IPv4 address
echo ============================================================
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$all = @(Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue); $hits = @($all | Where-Object { $_.InterfaceAlias -like '*Default Switch*' -and $_.IPAddress -notlike '169.254.*' }); if ($hits.Count -eq 0) { Write-Host 'No IPv4 address found on a vEthernet (Default Switch) adapter.'; Write-Host 'Available IPv4 addresses:'; $all | Select-Object InterfaceAlias,IPAddress,PrefixLength | Format-Table -AutoSize; exit 1 }; foreach ($h in $hits) { $prefix = [int]$h.PrefixLength; $maskUInt = [uint32]0; if ($prefix -gt 0) { $maskUInt = [uint32]([uint64]4294967295 - ([uint64]4294967295 -shr $prefix)) }; $ipBytes = [System.Net.IPAddress]::Parse($h.IPAddress).GetAddressBytes(); [array]::Reverse($ipBytes); $ipUInt = [BitConverter]::ToUInt32($ipBytes, 0); $netUInt = [uint32]($ipUInt -band $maskUInt); $netBytes = [BitConverter]::GetBytes([uint32]$netUInt); [array]::Reverse($netBytes); $network = ([System.Net.IPAddress]::new($netBytes)).ToString(); Write-Host ('Adapter    : ' + $h.InterfaceAlias); Write-Host ('Host IP    : ' + $h.IPAddress); Write-Host ('Prefix     : /' + $prefix); Write-Host ('Subnet CIDR: ' + $network + '/' + $prefix); Write-Host ('Example URL: http://' + $h.IPAddress + ':8765/'); Write-Host '' }; exit 0"
set "RC=%ERRORLEVEL%"
echo.
if not "%RC%"=="0" echo Step 1 failed with exit code %RC%.
pause
exit /b %RC%
