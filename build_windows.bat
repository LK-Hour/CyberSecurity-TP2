@echo off
REM Automated Windows Build Script
REM This script will automatically build the .exe file

echo ====================================
echo MALICIOUS DELETER - Windows Build
echo ====================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed!
    echo.
    echo Please download and install Python 3.x from:
    echo https://www.python.org/downloads/
    echo.
    echo Make sure to check "Add Python to PATH" during installation!
    pause
    exit /b 1
)

echo Python found!
echo.

REM Install PyInstaller
echo Installing PyInstaller...
python -m pip install pyinstaller

echo.
echo Building Windows executable...
echo.

REM Build the executable with no console window (stealth mode)
python -m PyInstaller --onefile ^
    --name malicious_deleter ^
    --noconsole ^
    --clean ^
    malicious_deleter.py

if errorlevel 1 (
    echo.
    echo ERROR: Build failed!
    pause
    exit /b 1
)

echo.
echo ====================================
echo Build Successful!
echo ====================================
echo.
echo Executable created: dist\malicious_deleter.exe
echo.
echo To test:
echo   dist\malicious_deleter.exe D:\TestFolder --auto
echo.
pause
