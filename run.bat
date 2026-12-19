@echo off
title DreamBuild AI - Next21 Local Server
color 0b

echo ===================================================
echo           Starting DreamBuild AI Website...
echo ===================================================
echo.

:: Check if Node.js is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    color 0c
    echo [ERROR] Node.js is not found in your PATH.
    echo Please install Node.js from https://nodejs.org/
    echo.
    pause
    exit /b
)

:: Navigate to the directory containing this batch file
cd /d "%~dp0"

echo [1/2] Launching local HTTP server...
start /b node server.js

:: Wait a brief moment for the server to bind the port
timeout /t 2 /nobreak >nul

echo [2/2] Opening website in your default browser...
start http://localhost:3000/

echo.
echo ===================================================
echo   Website is LIVE at: http://localhost:3000/
echo   Press Ctrl+C or close this window to stop server.
echo ===================================================
echo.

:: Keep window alive and monitor server
cmd /k
