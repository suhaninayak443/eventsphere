# EventSphere - Installation Guide (Without Docker)

## ✅ Prerequisites Installed
- ✅ Python 3.11.9
- ✅ Node.js 22.14.0

## 🚀 Step-by-Step Installation

### Step 1: Install Backend Dependencies

```cmd
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

### Step 2: Initialize Database

```cmd
python init_db.py
```

### Step 3: Start Backend Server

```cmd
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Keep this terminal open. Backend will run at: http://localhost:8000

### Step 4: Install Frontend Dependencies (New Terminal)

```cmd
cd frontend
npm install
```

### Step 5: Start Frontend Server

```cmd
npm run dev
```

Frontend will run at: http://localhost:3000

## 🎉 Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs
- **Alternative API Docs**: http://localhost:8000/redoc

## 📝 Create Your First Account

1. Go to http://localhost:3000
2. Click "Register"
3. Fill in the form:
   - Email: your@email.com
   - Username: yourusername
   - Password: yourpassword
   - Role: Choose "Event Organizer" or "Service Provider"
4. Click Register
5. You'll be automatically logged in!

## 🎯 Quick Test

### Test as Event Organizer:
1. Login with organizer account
2. Go to "My Events"
3. Click "Create Event"
4. Fill in event details
5. Browse "Services" to book

### Test as Service Provider:
1. Login with provider account
2. Go to Dashboard
3. Create a new service
4. Set price and availability

### Test as Admin:
1. Register with role "admin"
2. Access Admin Panel
3. View statistics
4. Manage users and services

## 🔧 Configuration

The application uses SQLite database (no PostgreSQL needed).
Database file: `backend/eventsphere.db`

To use PostgreSQL later:
1. Install PostgreSQL
2. Update `backend/.env`:
   ```
   DATABASE_URL=postgresql://user:pass@localhost:5432/eventsphere_db
   ```
3. Install psycopg2: `pip install psycopg2-binary`

## 🐛 Troubleshooting

### Backend won't start:
```cmd
cd backend
venv\Scripts\activate
pip install --upgrade pip
pip install -r requirements.txt
```

### Frontend won't start:
```cmd
cd frontend
del package-lock.json
rmdir /s node_modules
npm install
```

### Port already in use:
Change ports in commands:
- Backend: `--port 8001`
- Frontend: Edit `vite.config.js` to use port 3001

## 📚 Next Steps

1. ✅ Application is running
2. Create test accounts
3. Explore features
4. Check API docs at http://localhost:8000/docs
5. Customize and extend!

## 🎨 Customize

- **Frontend styling**: Edit `frontend/src/index.css` and Tailwind classes
- **Backend logic**: Modify files in `backend/app/api/v1/`
- **Database models**: Update `backend/app/models/models.py`

Enjoy building with EventSphere! 🚀
