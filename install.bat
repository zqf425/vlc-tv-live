@echo off
setlocal
set "SRC=%~dp0tv_live.lua"
set "DEST=%APPDATA%\vlc\lua\extensions"
if not exist "%SRC%" (
  echo tv_live.lua not found next to this installer.
  exit /b 1
)
if not exist "%DEST%" mkdir "%DEST%"
copy /Y "%SRC%" "%DEST%\tv_live.lua" >nul
if errorlevel 1 (
  echo Install failed.
  exit /b 1
)
echo Installed to %DEST%\tv_live.lua
echo Restart VLC, then open View - Extensions.
exit /b 0
