@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (
  echo Python 3.10 or newer is required.
  echo Install Python from https://www.python.org/downloads/windows/
  pause
  exit /b 1
)
py -3 --version
if errorlevel 1 exit /b 1
if not exist ".env" py -3 configure.py
if errorlevel 1 (
  echo Configuration failed.
  pause
  exit /b 1
)
echo.
echo Installation configuration completed.
echo Keep .env private. Never upload it to GitHub.
pause
