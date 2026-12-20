@echo off
setlocal
chcp 65001 >nul
set "display=hd"
if /i "%~1"=="native" set "display=native"
py -3.10 -B -X utf8 "%~dp0explorer-display\launch.py" %display% explore
if errorlevel 1 (
  pause
  exit /b 1
)
