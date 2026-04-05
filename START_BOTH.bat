@echo off
echo ════════════════════════════════════════════════════════════════
echo   EventSphere with CAPTCHA Authentication
echo ════════════════════════════════════════════════════════════════
echo.
echo Starting servers...
echo.

start "Backend Server" cmd /c START_BACKEND.bat
timeout /t 3 /nobreak >nul

start "Frontend Server" cmd /c START_FRONTEND.bat
timeout /t 5 /nobreak >nul

echo ✅ Servers started!
echo.
echo 🌐 Frontend: http://localhost:5173
echo 🔧 Backend:  http://localhost:8000
echo.
echo Opening browser...
timeout /t 2 /nobreak >nul
start http://localhost:5173

echo.
echo ✨ Ready! Your CAPTCHA keys are active.
echo.
echo Close the server windows to stop the application.
pause
