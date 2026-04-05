@echo off
cls
echo ╔════════════════════════════════════════════════════════════════╗
echo ║         EventSphere - LIVE SERVER with CAPTCHA Auth            ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

echo [1/3] Stopping any existing servers...
taskkill /F /FI "WINDOWTITLE eq Backend*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Frontend*" 2>nul
timeout /t 2 /nobreak >nul

echo [2/3] Starting Backend on Network (0.0.0.0:8000)...
start "Backend-Live" cmd /k "cd /d "%~dp0backend" && python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"
timeout /t 4 /nobreak >nul

echo [3/3] Starting Frontend on Network (0.0.0.0:5173)...
start "Frontend-Live" cmd /k "cd /d "%~dp0frontend" && npm run dev -- --host 0.0.0.0"
timeout /t 6 /nobreak >nul

echo.
echo ════════════════════════════════════════════════════════════════
echo ✅ LIVE SERVERS ARE RUNNING!
echo ════════════════════════════════════════════════════════════════
echo.
echo 🌐 LOCAL ACCESS:
echo    http://localhost:5173
echo    http://127.0.0.1:5173
echo.
echo 🌍 NETWORK ACCESS (from other devices):
echo    http://192.168.1.39:5173
echo.
echo 🔧 BACKEND API:
echo    http://192.168.1.39:8000
echo    http://192.168.1.39:8000/docs
echo.
echo 🔑 reCAPTCHA Keys Active:
echo    Site Key: 6LdJPGwsAAAAAFoa0S642NSWFROf550qJnyhMM2a
echo.
echo ════════════════════════════════════════════════════════════════
echo.
echo Opening browser...
timeout /t 3 /nobreak >nul

start http://192.168.1.39:5173

echo.
echo ✨ Live server is ready!
echo    Share http://192.168.1.39:5173 with others on your network
echo.
echo Press any key to stop servers...
pause >nul

echo.
echo Stopping servers...
taskkill /F /FI "WINDOWTITLE eq Backend-Live*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Frontend-Live*" 2>nul
echo Done!
