@echo off
echo Setting up EventSphere...

echo Setting up backend...
cd backend
python -m venv venv
call venv\Scripts\activate
pip install -r requirements.txt
copy .env.example .env
echo Backend setup complete

echo Initializing database...
python init_db.py
echo Database initialized

echo Setting up frontend...
cd ..\frontend
call npm install
echo Frontend setup complete

echo Setup complete! Run 'docker-compose up' to start the application
pause
