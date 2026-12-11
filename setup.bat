@echo off
setlocal
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\setup.ps1"
if errorlevel 1 (
  echo Setup failed. See docs\TROUBLESHOOTING.md
  exit /b 1
)
echo Setup completed. Run verify.bat, then start Jupyter Lab.
