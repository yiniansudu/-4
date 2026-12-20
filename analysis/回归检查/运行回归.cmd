@echo off
setlocal
py -3.10 -B -X utf8 "%~dp0run.py" %*
exit /b %errorlevel%
