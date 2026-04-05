@echo off
echo ========================================
echo   EventSphere - Quick Start
echo ========================================
echo.

REM Check if .env exists
if not exist "backend\.env" (
    echo [WARNING] .env file not found!
    echo.
    echo Creating .env file from template...
    copy backend\.env.example backend\.env
    echo.
    echo ========================================
    echo   IMPORTANT: Configure API Keys
    echo ========================================
    echo.
    echo You need to set up your JWT_SECRET key!
    echo.
    echo Quick setup:
    echo 1. Open a new terminal
    echo 2. Run: python -c "import secrets; print(secrets.token_urlsafe(32))"
    echo 3. Copy the output
    echo 4. Open backend\.env in a text editor
    echo 5. Replace JWT_SECRET value with your generated key
    echo.
    echo See QUICK_API_SETUP.md for detailed instructions
    echo.
    pause
)

echo Step 1: Installing Backend Dependencies...
cd backend
python -m pip install fastapi uvicorn sqlalchemy pydantic pydantic-settings python-jose passlib python-multipart bcrypt cryptography python-dotenv
echo.

echo Step 2: Creating Database...
python init_db.py
echo.

echo Step 3: Starting Backend Server...
echo Backend will run at: http://localhost:8000
echo API Docs at: http://localhost:8000/docs
echo.
start cmd /k "cd /d %CD% && python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"

timeout /t 5

echo Step 4: Installing Frontend Dependencies...
cd ..\frontend
call npm install
echo.

echo Step 5: Starting Frontend Server...
echo Frontend will run at: http://localhost:3000
echo.
start cmd /k "cd /d %CD% && npm run dev"

echo.
echo ========================================
echo   EventSphere is Starting!
echo ========================================
echo.
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:8000
echo API Docs: http://localhost:8000/docs
echo.
echo IMPORTANT: Make sure you've configured JWT_SECRET in backend\.env
echo See QUICK_API_SETUP.md for instructions
echo.
echo Press any key to open the application...
pause
start http://localhost:3000
