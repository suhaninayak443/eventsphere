# EventSphere - Project Structure

```
eventsphere/
│
├── backend/                          # FastAPI Backend
│   ├── app/
│   │   ├── __init__.py
│   │   ├── main.py                   # FastAPI application entry point
│   │   │
│   │   ├── api/                      # API routes
│   │   │   ├── __init__.py
│   │   │   └── v1/
│   │   │       ├── __init__.py
│   │   │       ├── auth.py           # Authentication endpoints
│   │   │       ├── events.py         # Event management
│   │   │       ├── services.py       # Service marketplace
│   │   │       ├── bookings.py       # Booking system
│   │   │       ├── payments.py       # Payment integration
│   │   │       ├── chat.py           # WebSocket chat
│   │   │       └── admin.py          # Admin panel
│   │   │
│   │   ├── core/                     # Core functionality
│   │   │   ├── config.py             # Configuration settings
│   │   │   └── security.py           # JWT & authentication
│   │   │
│   │   ├── db/                       # Database
│   │   │   └── database.py           # SQLAlchemy setup
│   │   │
│   │   ├── models/                   # Database models
│   │   │   └── models.py             # User, Event, Service, Booking, Payment
│   │   │
│   │   ├── schemas/                  # Pydantic schemas
│   │   │   └── schemas.py            # Request/Response models
│   │   │
│   │   └── services/                 # Business logic
│   │       ├── notifications.py      # Email/WhatsApp notifications
│   │       └── ml_recommendations.py # AI recommendation engine
│   │
│   ├── alembic/                      # Database migrations
│   ├── .env.example                  # Environment variables template
│   ├── alembic.ini                   # Alembic configuration
│   ├── Dockerfile                    # Docker configuration
│   ├── init_db.py                    # Database initialization
│   └── requirements.txt              # Python dependencies
│
├── frontend/                         # React Frontend
│   ├── src/
│   │   ├── components/               # Reusable components
│   │   │   ├── Navbar.jsx            # Navigation bar
│   │   │   └── PrivateRoute.jsx      # Protected route wrapper
│   │   │
│   │   ├── context/                  # React Context
│   │   │   └── AuthContext.jsx       # Authentication state
│   │   │
│   │   ├── pages/                    # Page components
│   │   │   ├── Home.jsx              # Landing page
│   │   │   ├── Login.jsx             # Login page
│   │   │   ├── Register.jsx          # Registration page
│   │   │   ├── Dashboard.jsx         # User dashboard
│   │   │   ├── Events.jsx            # Event management
│   │   │   ├── Services.jsx          # Service marketplace
│   │   │   ├── Bookings.jsx          # Booking management
│   │   │   └── AdminPanel.jsx        # Admin dashboard
│   │   │
│   │   ├── App.jsx                   # Main app component
│   │   ├── main.jsx                  # React entry point
│   │   └── index.css                 # Tailwind CSS
│   │
│   ├── Dockerfile                    # Docker configuration
│   ├── index.html                    # HTML template
│   ├── package.json                  # Node dependencies
│   ├── postcss.config.js             # PostCSS configuration
│   ├── tailwind.config.js            # Tailwind CSS configuration
│   └── vite.config.js                # Vite configuration
│
├── docker-compose.yml                # Docker Compose orchestration
├── .gitignore                        # Git ignore rules
│
├── README.md                         # Project overview
├── QUICKSTART.md                     # Quick start guide
├── API_DOCUMENTATION.md              # API reference
├── DEPLOYMENT.md                     # Deployment guide
├── FEATURES.md                       # Feature list
├── PROJECT_STRUCTURE.md              # This file
│
├── setup.sh                          # Linux/Mac setup script
├── setup.bat                         # Windows setup script
└── run.bat                           # Windows run script
```

## 📁 Key Directories

### Backend (`/backend`)
- **app/api/v1/**: RESTful API endpoints organized by feature
- **app/core/**: Core utilities (config, security, authentication)
- **app/models/**: SQLAlchemy database models
- **app/schemas/**: Pydantic validation schemas
- **app/services/**: Business logic (notifications, ML)

### Frontend (`/frontend`)
- **src/components/**: Reusable UI components
- **src/context/**: Global state management
- **src/pages/**: Route-based page components

## 🔧 Configuration Files

| File | Purpose |
|------|---------|
| `docker-compose.yml` | Multi-container orchestration |
| `backend/.env` | Backend environment variables |
| `backend/requirements.txt` | Python dependencies |
| `frontend/package.json` | Node.js dependencies |
| `alembic.ini` | Database migration config |

## 🗄️ Database Models

1. **User** - Authentication & profiles
2. **Event** - Event details & planning
3. **Service** - Service listings
4. **Booking** - Booking records
5. **Payment** - Payment transactions

## 🔌 API Endpoints

| Endpoint | Purpose |
|----------|---------|
| `/api/v1/auth/*` | Authentication |
| `/api/v1/events/*` | Event management |
| `/api/v1/services/*` | Service marketplace |
| `/api/v1/bookings/*` | Booking system |
| `/api/v1/payments/*` | Payment processing |
| `/api/v1/chat/*` | WebSocket chat |
| `/api/v1/admin/*` | Admin panel |

## 🎨 Frontend Routes

| Route | Component | Access |
|-------|-----------|--------|
| `/` | Home | Public |
| `/login` | Login | Public |
| `/register` | Register | Public |
| `/services` | Services | Public |
| `/dashboard` | Dashboard | Protected |
| `/events` | Events | Protected |
| `/bookings` | Bookings | Protected |
| `/admin` | AdminPanel | Admin Only |

## 🐳 Docker Services

| Service | Port | Purpose |
|---------|------|---------|
| postgres | 5432 | PostgreSQL database |
| redis | 6379 | Redis cache |
| backend | 8000 | FastAPI application |
| frontend | 3000 | React application |

## 📦 Key Dependencies

### Backend
- FastAPI - Web framework
- SQLAlchemy - ORM
- Pydantic - Validation
- JWT - Authentication
- Stripe - Payments
- scikit-learn - ML recommendations
- Redis - Caching
- Boto3 - AWS S3

### Frontend
- React 18 - UI framework
- React Router - Routing
- Axios - HTTP client
- Tailwind CSS - Styling
- React Query - Data fetching
- Stripe.js - Payment UI
- React Hot Toast - Notifications

## 🚀 Getting Started

1. **Quick Start**: See `QUICKSTART.md`
2. **API Reference**: See `API_DOCUMENTATION.md`
3. **Deployment**: See `DEPLOYMENT.md`
4. **Features**: See `FEATURES.md`
