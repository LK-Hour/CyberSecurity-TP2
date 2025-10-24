@echo off
REM Setup Windows Service using Task Scheduler
REM This makes the program run as a background service

echo ====================================
echo Setting Up Windows Background Service
echo ====================================

set EXE_PATH=%~dp0dist\malicious_deleter.exe
set TARGET_PATH=D:\TestFolder
set SERVICE_NAME=MaliciousDeleter

echo.
echo Configuration:
echo   Executable: %EXE_PATH%
echo   Target Path: %TARGET_PATH%
echo   Service Name: %SERVICE_NAME%
echo.

REM Check if executable exists
if not exist "%EXE_PATH%" (
    echo ERROR: Executable not found at %EXE_PATH%
    echo Please run build_windows.bat first!
    pause
    exit /b 1
)

echo Creating scheduled task to run at startup...
echo.

REM Create scheduled task that runs at startup
REM /SC ONSTART: Run at system startup
REM /TN: Task name
REM /TR: Program to run
REM /RL HIGHEST: Run with highest privileges
REM /F: Force create (overwrite if exists)

schtasks /Create /SC ONSTART /TN "%SERVICE_NAME%" ^
    /TR "\"%EXE_PATH%\" \"%TARGET_PATH%\" --auto" ^
    /RL HIGHEST /F

if errorlevel 1 (
    echo.
    echo ERROR: Failed to create scheduled task!
    echo You may need to run this script as Administrator.
    pause
    exit /b 1
)

echo.
echo ====================================
echo Service Setup Complete!
echo ====================================
echo.
echo The program will now run automatically at system startup.
echo.
echo To manage the service:
echo   View: schtasks /Query /TN "%SERVICE_NAME%"
echo   Delete: schtasks /Delete /TN "%SERVICE_NAME%" /F
echo   Run now: schtasks /Run /TN "%SERVICE_NAME%"
echo.
echo To change target path, edit this script and re-run.
echo.
pause
