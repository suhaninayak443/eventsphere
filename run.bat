@echo off
echo Starting EventSphere...

echo Starting backend server...
start cmd /k "cd backend && venv\Scripts\activate && python init_db.py && uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"

timeout /t 5

echo Starting frontend server...
start cmd /k "cd frontend && npm run dev"

echo EventSphere is starting...
echo Backend: http://localhost:8000
echo Frontend: http://localhost:3000
echo API Docs: http://localhost:8000/docs
pause
