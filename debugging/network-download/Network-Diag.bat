@echo off
setlocal
set "NETDIAG_BAT=%~f0"
set "NETDIAG_ARGS=%*"
set "NETDIAG_ELEVATE=0"

if not defined NETDIAG_ARGS goto :after_scan
echo(%*| findstr /i /c:"-Admin" >nul 2>&1
if not errorlevel 1 set "NETDIAG_ELEVATE=1"

:after_scan
if not "%NETDIAG_ELEVATE%"=="1" goto :run
fltmc >nul 2>&1
if not errorlevel 1 goto :run

echo Requesting administrator permission (optional; extra adapter/power details)...
echo (If you decline UAC, the diagnostic still runs without administrator rights.)
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "try { $bat=$env:NETDIAG_BAT; try { $root=[System.IO.Path]::GetPathRoot($bat); if ($root -match '^[A-Za-z]:\\$') { $drv=$root.TrimEnd([char]92); $ld=Get-CimInstance Win32_LogicalDisk -Filter ('DeviceID=' + [char]39 + $drv + [char]39) -ErrorAction Stop; if ($ld.DriveType -eq 4 -and $ld.ProviderName) { $bat=$ld.ProviderName.TrimEnd([char]92) + '\' + $bat.Substring($root.Length) } } } catch { }; $q=[char]34; $cmd='/c ' + $q + $q + $bat + $q; if ($env:NETDIAG_ARGS) { $cmd += ' ' + $env:NETDIAG_ARGS }; $cmd += $q; Start-Process -FilePath 'cmd.exe' -Verb RunAs -ArgumentList $cmd -ErrorAction Stop; exit 0 } catch { exit 1 }"
if not errorlevel 1 exit /b
echo Continuing without administrator rights...

:run
pushd "%~dp0" >nul 2>&1
set "NETDIAG_PS="
where powershell.exe >nul 2>&1
if not errorlevel 1 set "NETDIAG_PS=powershell.exe"
if not defined NETDIAG_PS (
  where pwsh.exe >nul 2>&1
  if not errorlevel 1 set "NETDIAG_PS=pwsh.exe"
)
if not defined NETDIAG_PS goto :nops
%NETDIAG_PS% -NoProfile -ExecutionPolicy Bypass -File "%~dp0network-diag.ps1" %*
set "NETDIAG_RC=%ERRORLEVEL%"
goto :finish
:nops
echo PowerShell was not found. Windows 10/11 includes Windows PowerShell 5.1.
set "NETDIAG_RC=9"
:finish
echo.
if not "%NETDIAG_RC%"=="0" echo The diagnostic exited with code %NETDIAG_RC%.
echo Done. The report network-diag-report-*.txt is in this folder or the fallback folder printed above.
echo Copy that .txt file back to Chief for review.
popd >nul 2>&1
pause
endlocal
