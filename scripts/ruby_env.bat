@echo off
rem ---------------------------------------------------------------------------
rem Locates a Ruby installation and prepends its bin directory to PATH.
rem
rem CALL this from another batch file. It deliberately does NOT use setlocal, so
rem that the PATH change and RUBY_ENV_OK survive back into the caller.
rem
rem   RUBY_ENV_OK=1   -> `ruby` and `bundle` are callable from here on
rem   RUBY_ENV_OK=    -> nothing found; caller should point the user at setup_env.ps1
rem ---------------------------------------------------------------------------

set "RUBY_ENV_OK="
set "RUBY_BIN="

rem Already on PATH? (a shell opened after installation, or a manual setup)
where bundle >nul 2>&1
if not errorlevel 1 (
  set "RUBY_ENV_OK=1"
  goto :eof
)

rem Known RubyInstaller locations, preferred versions first. 3.2 matches the
rem Dockerfile (ruby:3.2) and is the version the github-pages gem is happiest on;
rem Ruby 3.4+ drops default gems that older Jekyll still expects.
for %%D in (
  "C:\Ruby32-x64"
  "C:\Ruby33-x64"
  "C:\Ruby31-x64"
  "C:\Ruby34-x64"
  "%LOCALAPPDATA%\Programs\Ruby32-x64"
  "%LOCALAPPDATA%\Programs\Ruby33-x64"
  "%LOCALAPPDATA%\Programs\Ruby31-x64"
  "%LOCALAPPDATA%\Programs\Ruby34-x64"
) do (
  if not defined RUBY_BIN if exist "%%~D\bin\ruby.exe" set "RUBY_BIN=%%~D\bin"
)

rem Fallback: any C:\Ruby*-x64 install we did not list above.
if not defined RUBY_BIN (
  for /d %%D in ("C:\Ruby*-x64") do (
    if not defined RUBY_BIN if exist "%%~fD\bin\ruby.exe" set "RUBY_BIN=%%~fD\bin"
  )
)

if defined RUBY_BIN (
  set "PATH=%RUBY_BIN%;%PATH%"
  set "RUBY_ENV_OK=1"
)

goto :eof
