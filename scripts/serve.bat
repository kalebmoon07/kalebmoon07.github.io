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

pushd "%SITE_ROOT%"
echo Website available at http://localhost:5000/
echo Press Ctrl+C to stop the local Jekyll server.
bundle exec jekyll serve --port 5000 --config _config.yml,_config_local.yml
popd
echo.
echo Local Jekyll server has stopped.
pause
