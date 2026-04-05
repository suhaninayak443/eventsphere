@echo off
cls
echo ╔════════════════════════════════════════════════════════════════╗
echo ║         EventSphere - CAPTCHA Authentication System            ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

echo [1/4] Stopping any existing servers...
taskkill /F /FI "WINDOWTITLE eq Backend*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Frontend*" 2>nul
taskkill /F /IM "node.exe" 2>nul
timeout /t 2 /nobreak >nul

echo [2/4] Starting Backend Server (Port 8000)...
start "Backend-EventSphere" cmd /k "cd /d "%~dp0backend" && python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"
timeout /t 4 /nobreak >nul

echo [3/4] Starting Frontend Server (Port 5173)...
start "Frontend-EventSphere" cmd /k "cd /d "%~dp0frontend" && npm run dev"
timeout /t 6 /nobreak >nul

echo [4/4] Opening browser...
echo.
echo ════════════════════════════════════════════════════════════════
echo ✅ SERVERS ARE RUNNING!
echo ════════════════════════════════════════════════════════════════
echo.
echo 🌐 Frontend: http://localhost:5173
echo 🔧 Backend:  http://localhost:8000
echo 📚 API Docs: http://localhost:8000/docs
echo.
echo 🔑 reCAPTCHA Keys Active:
echo    Site Key: 6LdJPGwsAAAAAFoa0S642NSWFROf550qJnyhMM2a
echo.
echo ════════════════════════════════════════════════════════════════
timeout /t 3 /nobreak >nul

start http://localhost:5173

echo.
echo ✨ Application is ready! Check your browser.
echo.
echo Press any key to stop all servers and exit...
pause >nul

echo.
echo Stopping servers...
taskkill /F /FI "WINDOWTITLE eq Backend-EventSphere*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Frontend-EventSphere*" 2>nul
echo Done!
timeout /t 2 /nobreak >nul
