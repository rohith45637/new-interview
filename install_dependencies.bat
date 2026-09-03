@echo off
title AI Interview Platform - Setup Dependencies
color 0B

echo ================================================================
echo       AI Interview Platform - Dependency Installation
echo ================================================================
echo.

cd /d "%~dp0"

:: 1. Check Python
echo [1/4] Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Python is not installed or not in PATH!
    echo Please install Python 3.10+ from https://www.python.org/
    echo Make sure to check "Add Python to PATH" during installation.
    echo.
    pause
    exit /b 1
)
echo [OK] Python is detected.
echo.

:: 2. Check Node.js / NPM
echo [2/4] Checking Node.js and NPM installation...
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Node.js / NPM is not installed or not in PATH!
    echo Please install Node.js 18+ from https://nodejs.org/
    echo.
    pause
    exit /b 1
)
echo [OK] Node.js and NPM detected.
echo.

:: 3. Setup backend environment and install Python packages
echo [3/4] Installing Python backend dependencies...
if not exist "backend\.env" (
    if exist "backend\.env.example" (
        copy "backend\.env.example" "backend\.env" >nul
        echo [INFO] Created backend/.env configuration file.
    )
)
python -m pip install --upgrade pip
python -m pip install -r backend/requirements.txt
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Failed to install Python dependencies!
    pause
    exit /b 1
)
echo [OK] Backend dependencies installed successfully.
echo.

:: 4. Install frontend NPM packages
echo [4/4] Installing React frontend dependencies...
cd /d "%~dp0frontend"
call npm install
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Failed to install frontend npm packages!
    pause
    exit /b 1
)
cd /d "%~dp0"
echo [OK] Frontend dependencies installed successfully.
echo.

color 0A
echo ================================================================
echo   SUCCESS! All dependencies have been installed successfully.
echo   You can now double-click 'start_server.bat' to run the app.
echo ================================================================
echo.
pause
