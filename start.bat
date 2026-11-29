@echo off
setlocal
cd /d "%~dp0"
if not exist ".env" (
  echo Run install.bat first.
  pause
  exit /b 1
)
py -3 windows-agent.py
pause
