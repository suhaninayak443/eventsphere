# 🎉 EventSphere - Event Management Marketplace

> A complete, production-ready full-stack platform for organizing events and booking services

[![Python](https://img.shields.io/badge/Python-3.11-blue.svg)](https://www.python.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.104-green.svg)](https://fastapi.tiangolo.com/)
[![React](https://img.shields.io/badge/React-18.2-blue.svg)](https://reactjs.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## 🚀 One-Click Start

### Step 1: Setup JWT Secret (30 seconds)
```cmd
SETUP_JWT.bat
```
This will automatically generate and configure your JWT secret key.

### Step 2: Start Application
```cmd
START_HERE.bat
```

Then visit: **http://localhost:3000**

### Need API Keys?
See **[QUICK_API_SETUP.md](QUICK_API_SETUP.md)** for:
- JWT Secret (Required) - 30 seconds
- Stripe (Optional) - 10 minutes  
- Email (Optional) - 5 minutes
- AWS S3 (Optional) - 15 minutes

**Full guide**: [API_KEYS_SETUP_GUIDE.md](API_KEYS_SETUP_GUIDE.md)

## ✨ What is EventSphere?

EventSphere is a comprehensive marketplace platform that connects event organizers with service providers. Whether you're planning a wedding, birthday party, corporate event, or college fest, EventSphere helps you find and book all required services in one place.

### 🎯 Key Features

- **Multi-Role System**: Organizers, Service Providers, and Admins
- **Event Management**: Create and manage events with budget planning
- **Service Marketplace**: Browse 8+ service categories with advanced filters
- **Booking System**: Seamless booking with real-time availability
- **Payment Integration**: Stripe payment processing
- **AI Recommendations**: ML-powered service suggestions
- **Real-time Chat**: WebSocket-based messaging
- **Admin Dashboard**: Complete platform management
- **Commission Model**: 10% platform commission on bookings

## 🏗️ Tech Stack

### Backend
- **FastAPI** - Modern Python web framework
- **SQLAlchemy** - SQL toolkit and ORM
- **JWT** - Secure authentication
- **Stripe** - Payment processing
- **scikit-learn** - ML recommendations
- **WebSockets** - Real-time chat

### Frontend
- **React 18** - UI library
- **Tailwind CSS** - Utility-first styling
- **React Router** - Navigation
- **Axios** - HTTP client
- **React Query** - Data fetching

### Database
- **SQLite** (Development) - Zero configuration
- **PostgreSQL** (Production) - Scalable relational DB

## 📦 Installation

### Prerequisites
- Python 3.11+
- Node.js 18+

### Quick Setup

**Option 1: Automated (Recommended)**
```cmd
START_HERE.bat
```

**Option 2: Manual**

Backend:
```cmd
cd backend
python -m pip install fastapi uvicorn sqlalchemy pydantic pydantic-settings python-jose passlib python-multipart bcrypt cryptography python-dotenv
python init_db.py
python -m uvicorn app.main:app --reload
```

Frontend:
```cmd
cd frontend
npm install
npm run dev
```

## 🌐 Access Points

| Service | URL | Description |
|---------|-----|-------------|
| **Frontend** | http://localhost:3000 | Main application |
| **Backend API** | http://localhost:8000 | REST API |
| **API Docs** | http://localhost:8000/docs | Interactive Swagger UI |
| **ReDoc** | http://localhost:8000/redoc | Alternative API docs |

## 👥 User Roles

### 1. Event Organizer
- Create and manage events
- Browse service marketplace
- Book services
- Track bookings and payments
- Budget planning

### 2. Service Provider
- Create service listings
- Manage availability
- Set pricing
- View bookings
- Track earnings

### 3. Admin
- Platform statistics
- User management
- Service approval
- Revenue monitoring
- Analytics dashboard

## 📁 Project Structure

```
eventsphere/
├── backend/              # FastAPI Backend
│   ├── app/
│   │   ├── api/v1/      # API routes
│   │   ├── core/        # Config & security
│   │   ├── models/      # Database models
│   │   ├── schemas/     # Pydantic schemas
│   │   └── services/    # Business logic
│   └── requirements.txt
├── frontend/            # React Frontend
│   ├── src/
│   │   ├── components/  # UI components
│   │   ├── pages/       # Route pages
│   │   └── context/     # State management
│   └── package.json
└── docs/               # Documentation
```

## 🎨 Service Categories

- 🎨 **Decorators** - Stage setup, lighting, flowers
- 🍽️ **Caterers** - Food service, beverages, desserts
- 📸 **Photographers** - Event photos, videography
- 💄 **Beauticians** - Makeup, hair styling
- 🏛️ **Venues** - Banquet halls, outdoor spaces
- 🔊 **Sound Systems** - DJ services, audio equipment
- 🎤 **Anchors** - MC services, entertainment
- ➕ **More** - Transportation, security, custom services

## 🔐 Security Features

- JWT token authentication
- Password hashing (bcrypt)
- Role-based access control
- Protected API endpoints
- CORS configuration
- Input validation
- SQL injection prevention

## 📊 API Endpoints

### Authentication
- `POST /api/v1/auth/register` - Register user
- `POST /api/v1/auth/login` - Login user

### Events
- `POST /api/v1/events` - Create event
- `GET /api/v1/events` - List events
- `GET /api/v1/events/{id}` - Get event details
- `DELETE /api/v1/events/{id}` - Delete event

### Services
- `POST /api/v1/services` - Create service
- `GET /api/v1/services` - Browse services (with filters)
- `GET /api/v1/services/{id}` - Get service details
- `PUT /api/v1/services/{id}` - Update service

### Bookings
- `POST /api/v1/bookings` - Create booking
- `GET /api/v1/bookings` - List bookings
- `PATCH /api/v1/bookings/{id}/cancel` - Cancel booking

### Payments
- `POST /api/v1/payments/create-payment-intent` - Create payment
- `POST /api/v1/payments/webhook` - Stripe webhook

### Admin
- `GET /api/v1/admin/dashboard` - Dashboard statistics
- `GET /api/v1/admin/users` - List all users
- `PATCH /api/v1/admin/users/{id}/toggle-status` - Toggle user status

[See complete API documentation](API_DOCUMENTATION.md)

## 📚 Documentation

- **[QUICKSTART.md](QUICKSTART.md)** - Get started in 3 steps
- **[API_DOCUMENTATION.md](API_DOCUMENTATION.md)** - Complete API reference
- **[DEPLOYMENT.md](DEPLOYMENT.md)** - Production deployment guide
- **[FEATURES.md](FEATURES.md)** - Detailed feature list
- **[PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)** - Code organization
- **[VISUAL_GUIDE.md](VISUAL_GUIDE.md)** - Visual architecture guide
- **[INSTALL_GUIDE.md](INSTALL_GUIDE.md)** - Installation instructions
- **[FINAL_SUMMARY.md](FINAL_SUMMARY.md)** - Complete project summary

## 🚀 Deployment

### Docker (Recommended)
```bash
docker-compose up --build
```

### Production
See [DEPLOYMENT.md](DEPLOYMENT.md) for:
- AWS deployment (ECS, RDS, S3, CloudFront)
- DigitalOcean deployment
- Heroku deployment
- Environment configuration
- SSL setup
- Monitoring & logging

## 🧪 Testing

```bash
# Backend tests
cd backend
pytest

# Frontend tests
cd frontend
npm test
```

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- FastAPI for the amazing web framework
- React team for the UI library
- Tailwind CSS for the styling system
- Stripe for payment processing
- All open-source contributors

## 📞 Support

For issues, questions, or contributions:
- Open an issue on GitHub
- Check the documentation files
- Review the API documentation

## 🎉 What You Get

✅ **40+ Production Files**
✅ **30+ API Endpoints**
✅ **8 Complete UI Pages**
✅ **3 User Roles**
✅ **Comprehensive Documentation**
✅ **One-Click Setup**
✅ **Production Ready**
✅ **Scalable Architecture**

---

**Built with ❤️ using FastAPI, React, and modern web technologies**

Start building your event management platform today! 🚀
