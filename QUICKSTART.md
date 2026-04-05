# EventSphere - Quick Start Guide

## 🚀 Get Started in 3 Steps

### Option 1: Docker (Easiest - Recommended)

```bash
# 1. Start all services
docker-compose up --build

# That's it! Access:
# - Frontend: http://localhost:3000
# - Backend API: http://localhost:8000
# - API Docs: http://localhost:8000/docs
```

### Option 2: Manual Setup (Windows)

```bash
# 1. Run setup script
setup.bat

# 2. Start the application
run.bat

# Access:
# - Frontend: http://localhost:3000
# - Backend API: http://localhost:8000
# - API Docs: http://localhost:8000/docs
```

### Option 3: Manual Setup (Linux/Mac)

```bash
# 1. Make setup script executable
chmod +x setup.sh

# 2. Run setup
./setup.sh

# 3. Start backend
cd backend
source venv/bin/activate
python init_db.py
uvicorn app.main:app --reload

# 4. In new terminal, start frontend
cd frontend
npm run dev
```

## 📝 First Time Setup

### 1. Create Admin User
```bash
# Using API (after starting backend)
curl -X POST http://localhost:8000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "admin@eventsphere.com",
    "username": "admin",
    "password": "admin123",
    "full_name": "Admin User",
    "role": "admin"
  }'
```

### 2. Create Test Data

#### Create Event Organizer
```bash
curl -X POST http://localhost:8000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "organizer@test.com",
    "username": "organizer1",
    "password": "test123",
    "full_name": "John Organizer",
    "role": "organizer"
  }'
```

#### Create Service Provider
```bash
curl -X POST http://localhost:8000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "provider@test.com",
    "username": "provider1",
    "password": "test123",
    "full_name": "Jane Provider",
    "role": "provider"
  }'
```

## 🎯 Testing the Application

### 1. Register & Login
- Go to http://localhost:3000
- Click "Register"
- Fill in details and select role
- Login with credentials

### 2. As Event Organizer
- Create an event (My Events → Create Event)
- Browse services (Services menu)
- Book a service
- View bookings

### 3. As Service Provider
- Create services (Dashboard)
- Manage availability
- View bookings
- Track earnings

### 4. As Admin
- Access admin panel
- View statistics
- Manage users
- Approve services

## 🔧 Configuration

### Backend (.env)
```env
DATABASE_URL=postgresql://eventsphere:eventsphere123@localhost:5432/eventsphere_db
REDIS_URL=redis://localhost:6379
JWT_SECRET=your-secret-key-change-in-production
STRIPE_SECRET_KEY=sk_test_your_stripe_key
```

### Frontend
Update API URL in `frontend/src/context/AuthContext.jsx` if needed:
```javascript
const API_URL = 'http://localhost:8000'
```

## 📚 API Documentation

Access interactive API docs at:
- Swagger UI: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc

## 🐛 Troubleshooting

### Database Connection Error
```bash
# Check PostgreSQL is running
docker-compose ps

# Restart database
docker-compose restart postgres
```

### Port Already in Use
```bash
# Change ports in docker-compose.yml
# Backend: 8000 → 8001
# Frontend: 3000 → 3001
```

### Module Not Found
```bash
# Backend
cd backend
pip install -r requirements.txt

# Frontend
cd frontend
npm install
```

## 📞 Support

For issues or questions:
1. Check FEATURES.md for implemented features
2. Review API_DOCUMENTATION.md for API details
3. See DEPLOYMENT.md for production setup

## 🎉 Next Steps

1. Explore the admin panel
2. Create test events and services
3. Test the booking flow
4. Try the payment integration (test mode)
5. Customize the UI with Tailwind CSS
6. Add your own features!

## 🔐 Default Test Accounts

After running setup, you can create these test accounts:

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@test.com | admin123 |
| Organizer | organizer@test.com | test123 |
| Provider | provider@test.com | test123 |

## 📊 Sample Data

The application starts empty. Create your own:
- Events (weddings, birthdays, corporate)
- Services (caterers, decorators, photographers)
- Bookings
- Test payments

Enjoy building with EventSphere! 🚀
