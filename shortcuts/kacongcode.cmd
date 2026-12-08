@echo off
REM KacongCode CLI launcher. The installer adds this folder to the user PATH,
REM so `kacongcode` works from any terminal, just like `opencode`.
REM
REM Pass a directory or any CLI flag:
REM   kacongcode C:\path\to\project
REM   kacongcode --help

setlocal
set "APP_ROOT=%~dp0.."
for %%I in ("%APP_ROOT%") do set "APP_ROOT=%%~fI"
set "CLI=%APP_ROOT%\desktop-pkg\resources\opencode-cli.exe"

if not exist "%CLI%" (
  echo KacongCode CLI was not found at:
  echo   %CLI%
  echo Reinstall KacongCode and try again.
  pause
  exit /b 1
)

REM Keep the sidecar's state out of an installed OpenCode profile. These match
REM the folders configureApplication gives the desktop app.
set "XDG_DATA_HOME=%APPDATA%\ai.kacongcode.desktop\xdg\data"
set "XDG_CONFIG_HOME=%APPDATA%\ai.kacongcode.desktop\xdg\config"
set "XDG_CACHE_HOME=%APPDATA%\ai.kacongcode.desktop\xdg\cache"
set "XDG_STATE_HOME=%APPDATA%\ai.kacongcode.desktop\xdg\state"

if not exist "%XDG_DATA_HOME%" mkdir "%XDG_DATA_HOME%" >nul 2>&1
if not exist "%XDG_CONFIG_HOME%" mkdir "%XDG_CONFIG_HOME%" >nul 2>&1
if not exist "%XDG_CACHE_HOME%" mkdir "%XDG_CACHE_HOME%" >nul 2>&1
if not exist "%XDG_STATE_HOME%" mkdir "%XDG_STATE_HOME%" >nul 2>&1

title KacongCode CLI
"%CLI%" %*
exit /b %ERRORLEVEL%
