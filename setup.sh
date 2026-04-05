#!/bin/bash

echo "🚀 Setting up EventSphere..."

# Backend setup
echo "📦 Setting up backend..."
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
cp .env.example .env
echo "✅ Backend setup complete"

# Initialize database
echo "🗄️ Initializing database..."
python init_db.py
echo "✅ Database initialized"

# Frontend setup
echo "📦 Setting up frontend..."
cd ../frontend
npm install
echo "✅ Frontend setup complete"

echo "✨ Setup complete! Run 'docker-compose up' to start the application"
