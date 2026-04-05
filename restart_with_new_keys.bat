@echo off
echo ========================================
echo Restarting with YOUR reCAPTCHA Keys!
echo ========================================
echo.
echo Stopping old servers...
taskkill /F /FI "WINDOWTITLE eq Backend Server*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Frontend Server*" 2>nul
timeout /t 2 /nobreak >nul

echo.
echo Starting Backend Server...
start "Backend Server" cmd /k "cd backend && python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"

timeout /t 3 /nobreak >nul

echo Starting Frontend Server...
start "Frontend Server" cmd /k "cd frontend && npm run dev"

timeout /t 5 /nobreak >nul

echo.
echo ========================================
echo Servers Running with Real CAPTCHA!
echo ========================================
echo Backend:  http://localhost:8000
echo Frontend: http://localhost:5173
echo.
echo Your Keys:
echo Site Key: 6LdJPGwsAAAAAFoa0S642NSWFROf550qJnyhMM2a
echo Secret Key: 6LdJPGwsAAAAAFy08ZlqKuahqnsSH6ItmJH9Rcvx
echo.
echo Opening browser...
timeout /t 3 /nobreak >nul

start http://localhost:5173

echo.
echo All set! Test your CAPTCHA authentication now.
echo.
pause
