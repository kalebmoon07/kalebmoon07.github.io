<#
.SYNOPSIS
    One-time local setup for building this Jekyll site on Windows.

.DESCRIPTION
    Installs Ruby (with the MSYS2 devkit) if it is missing, then installs this
    project's gems into vendor/bundle. Safe to re-run: every step is skipped when
    it is already satisfied.

    Ruby 3.2 is the default because it matches the Dockerfile (FROM ruby:3.2) and
    the github-pages gem. Ruby 3.4+ removed default gems that the pinned Jekyll
    still expects, so do not "upgrade" this without testing a full build.

.PARAMETER RubyPackage
    winget package id to install when no Ruby is found.

.PARAMETER Yes
    Skip the confirmation prompt before installing Ruby.

.PARAMETER SkipRubyInstall
    Never install Ruby; fail instead if it is missing. Useful in CI.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File scripts\setup_env.ps1

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File scripts\setup_env.ps1 -Yes
#>
[CmdletBinding()]
param(
    [string] $RubyPackage = 'RubyInstallerTeam.RubyWithDevKit.3.2',
    [switch] $Yes,
    [switch] $SkipRubyInstall
)

$ErrorActionPreference = 'Stop'
$SiteRoot = Split-Path -Parent $PSScriptRoot

function Write-Step { param([string] $Message) Write-Host "==> $Message" -ForegroundColor Cyan }
function Write-Ok   { param([string] $Message) Write-Host "    $Message" -ForegroundColor Green }
function Write-Warn { param([string] $Message) Write-Host "    $Message" -ForegroundColor Yellow }

# Rebuild PATH from the registry so a freshly installed Ruby is visible without
# opening a new shell.
function Update-PathFromRegistry {
    $machine = [Environment]::GetEnvironmentVariable('Path', 'Machine')
    $user    = [Environment]::GetEnvironmentVariable('Path', 'User')
    $env:Path = @($machine, $user | Where-Object { $_ }) -join ';'
}

# Mirrors the probe order in ruby_env.bat. Returns a bin directory or $null.
function Find-RubyBin {
    $onPath = Get-Command ruby -ErrorAction SilentlyContinue
    if ($onPath) { return (Split-Path -Parent $onPath.Source) }

    $candidates = @(
        'C:\Ruby32-x64', 'C:\Ruby33-x64', 'C:\Ruby31-x64', 'C:\Ruby34-x64',
        (Join-Path $env:LOCALAPPDATA 'Programs\Ruby32-x64'),
        (Join-Path $env:LOCALAPPDATA 'Programs\Ruby33-x64'),
        (Join-Path $env:LOCALAPPDATA 'Programs\Ruby31-x64'),
        (Join-Path $env:LOCALAPPDATA 'Programs\Ruby34-x64')
    )
    $candidates += (Get-ChildItem 'C:\' -Directory -Filter 'Ruby*-x64' -ErrorAction SilentlyContinue |
                    Select-Object -ExpandProperty FullName)

    foreach ($root in $candidates) {
        if ($root -and (Test-Path (Join-Path $root 'bin\ruby.exe'))) { return (Join-Path $root 'bin') }
    }
    return $null
}

# This script is normally launched by double-clicking setup_env.bat, so report
# failures as a plain sentence rather than a PowerShell stack trace.
trap {
    Write-Host ''
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ''
    exit 1
}

Write-Host ''
Write-Host "Jekyll local environment setup" -ForegroundColor White
Write-Host "Site root: $SiteRoot"
Write-Host ''

# --- 1. Ruby ---------------------------------------------------------------
Write-Step 'Checking for Ruby'
$rubyBin = Find-RubyBin

if (-not $rubyBin) {
    if ($SkipRubyInstall) { throw 'Ruby not found and -SkipRubyInstall was specified.' }

    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        throw "Ruby not found and winget is unavailable. Install Ruby+Devkit 3.2 manually from https://rubyinstaller.org/ and re-run this script."
    }

    Write-Warn "Ruby is not installed."
    if (-not $Yes) {
        $answer = Read-Host "    Install '$RubyPackage' via winget now? [y/N]"
        if ($answer -notmatch '^(y|yes)$') { Write-Warn 'Aborted; nothing was installed.'; exit 1 }
    }

    Write-Step "Installing $RubyPackage (this takes a few minutes)"
    winget install --id $RubyPackage --exact --source winget --accept-package-agreements --accept-source-agreements
    if ($LASTEXITCODE -ne 0) { throw "winget install failed with exit code $LASTEXITCODE." }

    Update-PathFromRegistry
    $rubyBin = Find-RubyBin
    if (-not $rubyBin) { throw 'Ruby still not found after installation. Open a new terminal and re-run this script.' }
}

$env:Path = "$rubyBin;$env:Path"
Write-Ok "ruby: $(& ruby --version)"
Write-Ok "at:   $rubyBin"

# --- 2. MSYS2 build toolchain ----------------------------------------------
# Most gems here ship precompiled x64-mingw-ucrt binaries, so a missing toolchain
# is usually harmless. Only fail loudly later, during bundle install.
Write-Step 'Checking the MSYS2 build toolchain'
$ridk = Join-Path $rubyBin 'ridk.cmd'
if (Test-Path $ridk) {
    $msys = & $ridk version 2>&1 | Out-String
    if ($msys -match 'MSYS2') {
        Write-Ok 'MSYS2 toolchain present.'
    } else {
        Write-Warn 'MSYS2 toolchain not detected. If bundle install fails on a native gem, run:'
        Write-Warn "  $ridk install 3"
    }
} else {
    Write-Warn 'ridk not found (Ruby installed without devkit). Native gems may fail to build.'
}

# --- 3. bundler ------------------------------------------------------------
Write-Step 'Checking bundler'
if (Get-Command bundle -ErrorAction SilentlyContinue) {
    Write-Ok "bundler: $(& bundle --version)"
} else {
    Write-Step 'Installing bundler'
    & gem install bundler --no-document
    if ($LASTEXITCODE -ne 0) { throw "gem install bundler failed with exit code $LASTEXITCODE." }
    Write-Ok "bundler: $(& bundle --version)"
}

# --- 4. Project gems -------------------------------------------------------
Push-Location $SiteRoot
try {
    # vendor/ and .bundle/ are already gitignored, so keeping gems in-tree is tidy
    # and avoids polluting the global gem set.
    Write-Step 'Configuring bundler (path = vendor/bundle)'
    & bundle config set --local path 'vendor/bundle'
    if ($LASTEXITCODE -ne 0) { throw "bundle config failed with exit code $LASTEXITCODE." }

    Write-Step 'Installing project gems (this takes a few minutes on first run)'
    & bundle install
    if ($LASTEXITCODE -ne 0) { throw "bundle install failed with exit code $LASTEXITCODE." }

    Write-Step 'Verifying Jekyll'
    & bundle exec jekyll --version
    if ($LASTEXITCODE -ne 0) { throw "bundle exec jekyll failed with exit code $LASTEXITCODE." }
}
finally {
    Pop-Location
}

Write-Host ''
Write-Host 'Setup complete.' -ForegroundColor Green
Write-Host ''
Write-Host '  Serve the site:  scripts\serve.bat        -> http://localhost:5000/'
Write-Host '  Sync from CV:    python scripts\sync_from_resume.py'
Write-Host ''
