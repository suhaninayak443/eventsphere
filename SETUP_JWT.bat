@echo off
echo ========================================
echo   EventSphere - JWT Secret Setup
echo ========================================
echo.

REM Check if .env exists, if not create from example
if not exist "backend\.env" (
    echo Creating .env file from template...
    copy backend\.env.example backend\.env
    echo.
)

echo Generating secure JWT secret...
echo.
python generate_jwt_secret.py

echo.
echo ========================================
echo   Setup Complete!
echo ========================================
echo.
echo You can now run: START_HERE.bat
echo.
pause
