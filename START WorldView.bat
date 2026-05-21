@echo off
title WorldView
echo.
echo  Starting WorldView...
echo.

:: Check if Node is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo  ERROR: Node.js is not installed.
    echo.
    echo  Please go to https://nodejs.org and download the Windows Installer.
    echo  Then double-click this file again.
    echo.
    pause
    exit
)

:: Install packages if needed
if not exist "node_modules" (
    echo  First run - installing packages, this takes about 30 seconds...
    echo.
    call npm install
    echo.
)

:: Open browser after 2 seconds
start "" timeout /t 2 >nul && start "" "http://localhost:3000"

:: Start the server
echo  WorldView is running! Opening your browser now...
echo  When you want to stop it, close this window.
echo.
node server/index.js
