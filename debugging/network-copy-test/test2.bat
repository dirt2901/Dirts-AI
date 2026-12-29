@echo off
setlocal
pushd "%~dp0" >nul 2>&1
set "TEST2_PS="
where powershell.exe >nul 2>&1
if not errorlevel 1 set "TEST2_PS=powershell.exe"
if not defined TEST2_PS (
  where pwsh.exe >nul 2>&1
  if not errorlevel 1 set "TEST2_PS=pwsh.exe"
)
if not defined TEST2_PS goto :nops
%TEST2_PS% -NoProfile -ExecutionPolicy Bypass -File "%~dp0test2.ps1" %*
set "TEST2_RC=%ERRORLEVEL%"
goto :finish
:nops
echo PowerShell was not found. Windows 10/11 includes Windows PowerShell 5.1.
set "TEST2_RC=9"
:finish
echo.
if not "%TEST2_RC%"=="0" echo test2 exited with code %TEST2_RC%.
echo Done. The report test2-report-*.txt is in this folder or the fallback folder printed above.
echo Copy that .txt file back for review.
popd >nul 2>&1
pause
endlocal
