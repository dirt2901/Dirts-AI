@echo off
setlocal
set "UW_BAT=%~f0"
set "UW_ARGS=%*"

fltmc >nul 2>&1
if not errorlevel 1 goto :run

echo Requesting administrator permission (needed to install the Wi-Fi driver)...
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "try { $bat=$env:UW_BAT; try { $root=[System.IO.Path]::GetPathRoot($bat); if ($root -match '^[A-Za-z]:\\$') { $drv=$root.TrimEnd([char]92); $ld=Get-CimInstance Win32_LogicalDisk -Filter ('DeviceID=' + [char]39 + $drv + [char]39) -ErrorAction Stop; if ($ld.DriveType -eq 4 -and $ld.ProviderName) { $bat=$ld.ProviderName.TrimEnd([char]92) + '\' + $bat.Substring($root.Length) } } } catch { }; $q=[char]34; $cmd='/c ' + $q + $q + $bat + $q; if ($env:UW_ARGS) { $cmd += ' ' + $env:UW_ARGS }; $cmd += $q; Start-Process -FilePath 'cmd.exe' -Verb RunAs -ArgumentList $cmd -ErrorAction Stop; exit 0 } catch { exit 1 }"
if not errorlevel 1 exit /b
echo UAC declined or elevation failed - the driver cannot be installed without administrator rights.
pause
exit /b 1

:run
pushd "%~dp0" >nul 2>&1
set "UW_PS="
where powershell.exe >nul 2>&1
if not errorlevel 1 set "UW_PS=powershell.exe"
if not defined UW_PS (
  where pwsh.exe >nul 2>&1
  if not errorlevel 1 set "UW_PS=pwsh.exe"
)
if not defined UW_PS goto :nops
%UW_PS% -NoProfile -ExecutionPolicy Bypass -File "%~dp0update-wifi-driver.ps1" %*
set "UW_RC=%ERRORLEVEL%"
goto :finish
:nops
echo PowerShell was not found. Windows 10/11 includes Windows PowerShell 5.1.
set "UW_RC=9"
:finish
echo.
if not "%UW_RC%"=="0" echo Update exited with code %UW_RC%.
echo Done. The report update-wifi-report-*.txt is in this folder or the fallback folder printed above.
echo Copy that .txt file back for review.
popd >nul 2>&1
pause
endlocal
