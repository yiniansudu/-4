@echo off
setlocal
chcp 65001 >nul
py -3.10 -B -X utf8 "%~dp0explorer-display\launch.py" native explore
if errorlevel 1 (
  pause
  exit /b 1
)
