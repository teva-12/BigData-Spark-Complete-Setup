@echo off
setlocal
cd /d "%~dp0"
echo This removes only this repository's .venv and generated Spark output folders.
choice /C YN /M "Continue"
if errorlevel 2 exit /b 0
if exist ".venv" rmdir /s /q ".venv"
if exist "output" rmdir /s /q "output"
if exist "spark-warehouse" rmdir /s /q "spark-warehouse"
if exist "metastore_db" rmdir /s /q "metastore_db"
if exist "derby.log" del /q "derby.log"
echo Project environment cleaned. Python and Java were not uninstalled.
