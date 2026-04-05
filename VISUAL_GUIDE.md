# 🎨 EventSphere - Visual Guide

## 🏠 Application Flow

```
┌─────────────────────────────────────────────────────────────┐
│                     EVENTSPHERE                              │
│              Event Management Marketplace                    │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
        ┌───────────────────────────────────────┐
        │         Landing Page (Home)            │
        │  - Hero Section                        │
        │  - Service Categories                  │
        │  - Call to Action                      │
        └───────────────────────────────────────┘
                            │
                ┌───────────┴───────────┐
                │                       │
                ▼                       ▼
        ┌───────────┐           ┌───────────┐
        │  Register  │           │   Login   │
        └───────────┘           └───────────┘
                │                       │
                └───────────┬───────────┘
                            ▼
                ┌───────────────────────┐
                │   Select User Role    │
                ├───────────────────────┤
                │ • Event Organizer     │
                │ • Service Provider    │
                │ • Admin               │
                └───────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        │                   │                   │
        ▼                   ▼                   ▼
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│  ORGANIZER   │    │   PROVIDER   │    │    ADMIN     │
│  Dashboard   │    │   Dashboard  │    │   Dashboard  │
└──────────────┘    └──────────────┘    └──────────────┘
        │                   │                   │
        ▼                   ▼                   ▼
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│ My Events    │    │ My Services  │    │ User Mgmt    │
│ • Create     │    │ • Create     │    │ • View All   │
│ • View       │    │ • Edit       │    │ • Activate   │
│ • Delete     │    │ • Pricing    │    │ • Deactivate │
└──────────────┘    └──────────────┘    └──────────────┘
        │                   │                   │
        ▼                   ▼                   ▼
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│ Browse       │    │ View         │    │ Service      │
│ Services     │    │ Bookings     │    │ Approval     │
│ • Filter     │    │ • Earnings   │    │ • Approve    │
│ • Search     │    │ • Analytics  │    │ • Reject     │
└──────────────┘    └──────────────┘    └──────────────┘
        │                                       │
        ▼                                       ▼
┌──────────────┐                        ┌──────────────┐
│ Book Service │                        │ Analytics    │
│ • Select     │                        │ • Revenue    │
│ • Date       │                        │ • Users      │
│ • Confirm    │                        │ • Bookings   │
└──────────────┘                        └──────────────┘
        │
        ▼
┌──────────────┐
│ Payment      │
│ • Stripe     │
│ • Confirm    │
└──────────────┘
        │
        ▼
┌──────────────┐
│ Booking      │
│ Confirmed    │
│ ✓ Email Sent │
└──────────────┘
```

## 🗄️ Database Schema

```
┌─────────────────────┐
│       USERS         │
├─────────────────────┤
│ id (PK)             │
│ email               │
│ username            │
│ hashed_password     │
│ full_name           │
│ phone               │
│ role                │◄────┐
│ is_active           │     │
│ is_premium          │     │
│ created_at          │     │
└─────────────────────┘     │
         │                  │
         │ organizer_id     │
         ▼                  │
┌─────────────────────┐     │
│       EVENTS        │     │
├─────────────────────┤     │
│ id (PK)             │     │
│ title               │     │
│ description         │     │
│ event_type          │     │
│ event_date          │     │
│ location            │     │
│ budget              │     │
│ organizer_id (FK)   │─────┘
│ created_at          │
└─────────────────────┘
         │
         │ event_id
         ▼
┌─────────────────────┐
│      BOOKINGS       │
├─────────────────────┤
│ id (PK)             │
│ event_id (FK)       │
│ service_id (FK)     │◄────┐
│ organizer_id (FK)   │     │
│ booking_date        │     │
│ status              │     │
│ total_amount        │     │
│ commission          │     │
│ payment_status      │     │
│ created_at          │     │
└─────────────────────┘     │
         │                  │
         │ booking_id       │
         ▼                  │
┌─────────────────────┐     │
│      PAYMENTS       │     │
├─────────────────────┤     │
│ id (PK)             │     │
│ booking_id (FK)     │     │
│ amount              │     │
│ stripe_payment_id   │     │
│ status              │     │
│ created_at          │     │
└─────────────────────┘     │
                            │
         ┌──────────────────┘
         │
┌─────────────────────┐
│      SERVICES       │
├─────────────────────┤
│ id (PK)             │
│ title               │
│ description         │
│ category            │
│ price               │
│ location            │
│ rating              │
│ total_reviews       │
│ provider_id (FK)    │
│ is_available        │
│ images              │
│ created_at          │
└─────────────────────┘
```

## 🔄 API Request Flow

```
┌──────────────┐
│   Frontend   │
│  (React)     │
└──────────────┘
        │
        │ HTTP Request
        │ (Axios)
        ▼
┌──────────────────────────────────────┐
│         FastAPI Backend              │
├──────────────────────────────────────┤
│  1. CORS Middleware                  │
│     ↓                                │
│  2. Route Handler                    │
│     ↓                                │
│  3. JWT Authentication               │
│     ↓                                │
│  4. Request Validation (Pydantic)    │
│     ↓                                │
│  5. Business Logic                   │
│     ↓                                │
│  6. Database Query (SQLAlchemy)      │
│     ↓                                │
│  7. Response Serialization           │
└──────────────────────────────────────┘
        │
        │ JSON Response
        ▼
┌──────────────┐
│   Frontend   │
│  (Update UI) │
└──────────────┘
```

## 🎯 Service Categories

```
┌─────────────────────────────────────────────────────┐
│              SERVICE MARKETPLACE                     │
├─────────────────────────────────────────────────────┤
│                                                      │
│  🎨 Decorators      🍽️ Caterers                     │
│  • Stage Setup      • Food Service                   │
│  • Lighting         • Beverages                      │
│  • Flowers          • Desserts                       │
│                                                      │
│  📸 Photographers   💄 Beauticians                   │
│  • Event Photos     • Makeup                         │
│  • Videography      • Hair Styling                   │
│  • Drone Shots      • Spa Services                   │
│                                                      │
│  🏛️ Venues          🔊 Sound Systems                │
│  • Banquet Halls    • DJ Services                    │
│  • Outdoor Spaces   • Audio Equipment                │
│  • Hotels           • Lighting                       │
│                                                      │
│  🎤 Anchors         ➕ More Services                 │
│  • MC Services      • Transportation                 │
│  • Entertainment    • Security                       │
│  • Coordination     • Custom Services                │
│                                                      │
└─────────────────────────────────────────────────────┘
```

## 💳 Payment Flow

```
┌──────────────┐
│  Organizer   │
│  Books       │
│  Service     │
└──────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  Create Booking                  │
│  • Service Price: $5,000         │
│  • Commission (10%): $500        │
│  • Total: $5,500                 │
└──────────────────────────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  Payment Intent (Stripe)         │
│  • Create payment intent         │
│  • Return client_secret          │
└──────────────────────────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  Frontend Payment Form           │
│  • Stripe Elements               │
│  • Card Details                  │
│  • Confirm Payment               │
└──────────────────────────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  Stripe Processing               │
│  • Validate Card                 │
│  • Process Payment               │
│  • Send Webhook                  │
└──────────────────────────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  Backend Webhook Handler         │
│  • Update booking status         │
│  • Update payment status         │
│  • Send confirmation email       │
└──────────────────────────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  Booking Confirmed               │
│  • Provider gets $5,000          │
│  • Platform gets $500            │
│  • Email notifications sent      │
└──────────────────────────────────┘
```

## 🔐 Authentication Flow

```
┌──────────────┐
│   Register   │
└──────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  1. Hash Password (bcrypt)       │
│  2. Create User Record           │
│  3. Generate JWT Token           │
│  4. Return Token + User Data     │
└──────────────────────────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  Store in LocalStorage           │
│  • token                         │
│  • user data                     │
└──────────────────────────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  All API Requests                │
│  Header: Authorization: Bearer   │
│          <token>                 │
└──────────────────────────────────┘
        │
        ▼
┌──────────────────────────────────┐
│  Backend Validates Token         │
│  • Decode JWT                    │
│  • Check expiration              │
│  • Extract user_id & role        │
│  • Allow/Deny access             │
└──────────────────────────────────┘
```

## 📊 Admin Dashboard

```
┌─────────────────────────────────────────────────────┐
│              ADMIN DASHBOARD                         │
├─────────────────────────────────────────────────────┤
│                                                      │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐         │
│  │  Users   │  │  Events  │  │ Services │         │
│  │   150    │  │    75    │  │   300    │         │
│  └──────────┘  └──────────┘  └──────────┘         │
│                                                      │
│  ┌──────────┐  ┌──────────┐                        │
│  │ Bookings │  │ Revenue  │                        │
│  │   120    │  │ $45,000  │                        │
│  └──────────┘  └──────────┘                        │
│                                                      │
├─────────────────────────────────────────────────────┤
│              USER MANAGEMENT                         │
├─────────────────────────────────────────────────────┤
│  ID │ Username │ Email        │ Role     │ Status  │
│  1  │ john     │ john@...     │ Organizer│ Active  │
│  2  │ jane     │ jane@...     │ Provider │ Active  │
│  3  │ admin    │ admin@...    │ Admin    │ Active  │
│                                                      │
│  [Toggle Status] [View Details]                     │
└─────────────────────────────────────────────────────┘
```

## 🎨 Color Scheme

```
Primary Colors:
┌────────────────────────────────────┐
│  Primary:   #6366f1 (Indigo)      │
│  Secondary: #8b5cf6 (Purple)      │
│  Success:   #10b981 (Green)       │
│  Warning:   #f59e0b (Amber)       │
│  Error:     #ef4444 (Red)         │
│  Gray:      #6b7280 (Gray)        │
└────────────────────────────────────┘

Gradients:
┌────────────────────────────────────┐
│  Hero: from-primary to-secondary   │
│  Cards: bg-gray-50                 │
│  Hover: hover:shadow-lg            │
└────────────────────────────────────┘
```

## 📱 Responsive Design

```
Mobile (< 768px)
┌─────────────┐
│   Header    │
├─────────────┤
│   Content   │
│   (Stack)   │
│             │
│   Card 1    │
│   Card 2    │
│   Card 3    │
└─────────────┘

Tablet (768px - 1024px)
┌──────────────────────┐
│      Header          │
├──────────────────────┤
│  Card 1  │  Card 2   │
│  Card 3  │  Card 4   │
└──────────────────────┘

Desktop (> 1024px)
┌────────────────────────────────┐
│          Header                │
├────────────────────────────────┤
│ Card 1 │ Card 2 │ Card 3 │ 4  │
│ Card 5 │ Card 6 │ Card 7 │ 8  │
└────────────────────────────────┘
```

## 🚀 Deployment Architecture

```
┌─────────────────────────────────────────────────┐
│              PRODUCTION SETUP                    │
└─────────────────────────────────────────────────┘
                      │
        ┌─────────────┴─────────────┐
        │                           │
        ▼                           ▼
┌──────────────┐            ┌──────────────┐
│   Frontend   │            │   Backend    │
│   (S3 +      │            │   (ECS/EC2)  │
│  CloudFront) │            │              │
└──────────────┘            └──────────────┘
        │                           │
        │                           ▼
        │                   ┌──────────────┐
        │                   │  PostgreSQL  │
        │                   │    (RDS)     │
        │                   └──────────────┘
        │                           │
        │                           ▼
        │                   ┌──────────────┐
        │                   │    Redis     │
        │                   │(ElastiCache) │
        │                   └──────────────┘
        │                           │
        └───────────────────────────▼
                        ┌──────────────┐
                        │   AWS S3     │
                        │   (Media)    │
                        └──────────────┘
```

This visual guide helps you understand the complete architecture and flow of EventSphere! 🎉
