@echo off
rem ---------------------------------------------------------------------------
rem Double-clickable wrapper around setup_env.ps1.
rem
rem Any arguments are forwarded to the PowerShell script, e.g.
rem     setup_env.bat -Yes
rem     setup_env.bat -SkipRubyInstall
rem ---------------------------------------------------------------------------
setlocal

set "PS_SCRIPT=%~dp0setup_env.ps1"

if not exist "%PS_SCRIPT%" (
  echo Could not find setup_env.ps1 next to this script.
  echo Expected: %PS_SCRIPT%
  echo.
  pause
  exit /b 1
)

rem Prefer PowerShell 7 when it is installed; Windows PowerShell 5.1 also works.
set "PS_EXE=powershell"
where pwsh >nul 2>&1
if not errorlevel 1 set "PS_EXE=pwsh"

"%PS_EXE%" -NoProfile -ExecutionPolicy Bypass -File "%PS_SCRIPT%" %*
set "RC=%ERRORLEVEL%"

echo.
if not "%RC%"=="0" (
  echo Setup failed with exit code %RC%.
) else (
  echo Setup finished. You can now run scripts\serve.bat
)
echo.
pause
exit /b %RC%
