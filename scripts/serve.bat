@echo off
setlocal

set "SITE_ROOT=%CD%"
if not exist "%SITE_ROOT%\_config.yml" (
  if exist "%SITE_ROOT%\..\_config.yml" (
    set "SITE_ROOT=%SITE_ROOT%\.."
  )
)

if not exist "%SITE_ROOT%\_config.yml" (
  echo Could not find _config.yml in the current folder or its parent.
  echo Please run this script from the website root or the scripts folder.
  echo.
  pause
  exit /b 1
)

rem Put Ruby on PATH even when it was not added globally / this shell predates it.
call "%~dp0ruby_env.bat"

if not defined RUBY_ENV_OK (
  echo Ruby and bundler were not found on this machine.
  echo.
  echo Run the one-time setup first:
  echo     %~dp0setup_env.bat
  echo.
  pause
  exit /b 1
)

pushd "%SITE_ROOT%"

rem Are this project's gems actually installed?
call bundle check >nul 2>&1
if errorlevel 1 (
  echo Ruby was found, but this project's gems are not installed yet.
  echo.
  echo Run:
  echo     %~dp0setup_env.bat
  echo.
  popd
  pause
  exit /b 1
)

echo Website available at http://localhost:5000/
echo Press Ctrl+C to stop the local Jekyll server.
call bundle exec jekyll serve --port 5000 --config _config.yml,_config_local.yml
popd
echo.
echo Local Jekyll server has stopped.
pause
