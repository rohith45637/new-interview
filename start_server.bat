@echo off
title AI Interview Platform - Server Launcher
color 0B

echo ================================================================
echo             AI Interview Platform - Starting App
echo ================================================================
echo.

cd /d "%~dp0"

:: 1. Launch FastAPI Backend in a separate window
echo Starting Backend Server on http://127.0.0.1:8000 ...
start "AI Interview - Backend Server" cmd /k "title AI Interview - Backend && cd /d %~dp0backend && python -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload"

:: 2. Launch Vite Frontend in a separate window
echo Starting Frontend Server on http://localhost:5173 ...
start "AI Interview - Frontend Server" cmd /k "title AI Interview - Frontend && cd /d %~dp0frontend && npm run dev"

:: 3. Wait for servers to spin up
echo.
echo Waiting for servers to initialize...
timeout /t 4 /nobreak >nul

:: 4. Automatically open browser to localhost:5173
echo Opening browser to http://localhost:5173 ...
start http://localhost:5173

color 0A
echo.
echo ================================================================
echo   App is running!
echo   - Frontend: http://localhost:5173
echo   - Backend:  http://localhost:8000 (API Docs: http://localhost:8000/docs)
echo.
echo   Do not close the Backend and Frontend command windows while
echo   using the application. Close them when you want to stop.
echo ================================================================
echo.
pause
