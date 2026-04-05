# 🔑 API Keys Setup Flowchart

## Quick Decision Tree

```
┌─────────────────────────────────────────┐
│  Do you want to run EventSphere now?    │
└─────────────────────────────────────────┘
                    │
                    ▼
        ┌───────────────────────┐
        │   YES - Quick Start   │
        └───────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────┐
│  Step 1: Generate JWT Secret (REQUIRED)        │
│  Run: SETUP_JWT.bat                             │
│  Time: 30 seconds                               │
└─────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────┐
│  Step 2: Start Application                      │
│  Run: START_HERE.bat                            │
│  Time: 2-3 minutes                              │
└─────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────┐
│  ✅ Application Running!                        │
│  http://localhost:3000                          │
└─────────────────────────────────────────────────┘
                    │
                    ▼
        ┌───────────────────────┐
        │  Add features later?  │
        └───────────────────────┘
                    │
        ┌───────────┴───────────┐
        │                       │
        ▼                       ▼
┌──────────────┐        ┌──────────────┐
│   Payments   │        │    Email     │
│   (Stripe)   │        │ Notifications│
│  10 minutes  │        │  5 minutes   │
└──────────────┘        └──────────────┘
        │                       │
        └───────────┬───────────┘
                    ▼
            ┌──────────────┐
            │ Image Upload │
            │   (AWS S3)   │
            │  15 minutes  │
            └──────────────┘
```

## Priority Setup Guide

### 🔴 CRITICAL (Required to run)
```
┌─────────────────────────────────────────┐
│  JWT_SECRET                             │
│  ✓ Required for authentication          │
│  ✓ Takes 30 seconds                     │
│  ✓ Run: SETUP_JWT.bat                   │
└─────────────────────────────────────────┘
```

### 🟡 IMPORTANT (For core features)
```
┌─────────────────────────────────────────┐
│  STRIPE_SECRET_KEY                      │
│  ✓ Required for payments                │
│  ✓ Takes 10 minutes                     │
│  ✓ Free test mode available             │
│  ✓ See: QUICK_API_SETUP.md              │
└─────────────────────────────────────────┘
```

### 🟢 OPTIONAL (Nice to have)
```
┌─────────────────────────────────────────┐
│  SMTP Settings (Email)                  │
│  ✓ For booking confirmations            │
│  ✓ Takes 5 minutes                      │
│  ✓ Free with Gmail                      │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│  AWS S3 Keys (Image Upload)             │
│  ✓ For service photos                   │
│  ✓ Takes 15 minutes                     │
│  ✓ Free tier available                  │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│  WhatsApp API (Notifications)           │
│  ✓ For WhatsApp messages                │
│  ✓ Takes 20 minutes                     │
│  ✓ Requires Twilio account              │
└─────────────────────────────────────────┘
```

## Setup Time Estimates

```
┌────────────────────────────────────────────────────┐
│  Configuration Level    │  Time    │  Features     │
├────────────────────────────────────────────────────┤
│  Minimal (JWT only)     │  1 min   │  Auth only    │
│  Basic (+ Stripe)       │  11 min  │  + Payments   │
│  Standard (+ Email)     │  16 min  │  + Emails     │
│  Full (+ AWS S3)        │  31 min  │  + Images     │
│  Complete (+ WhatsApp)  │  51 min  │  Everything   │
└────────────────────────────────────────────────────┘
```

## Feature Dependency Map

```
┌─────────────────────────────────────────────────────┐
│                   JWT_SECRET                        │
│              (Authentication Core)                  │
└─────────────────────────────────────────────────────┘
                        │
        ┌───────────────┼───────────────┐
        │               │               │
        ▼               ▼               ▼
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│   Register   │ │    Login     │ │   Profile    │
│   Account    │ │    Users     │ │  Management  │
└──────────────┘ └──────────────┘ └──────────────┘
        │               │               │
        └───────────────┼───────────────┘
                        │
                        ▼
        ┌───────────────────────────────┐
        │      Create Events            │
        │      Browse Services          │
        │      View Dashboard           │
        └───────────────────────────────┘
                        │
                        ▼
        ┌───────────────────────────────┐
        │      STRIPE_SECRET_KEY        │
        │      (Payment Processing)     │
        └───────────────────────────────┘
                        │
                        ▼
        ┌───────────────────────────────┐
        │      Book Services            │
        │      Process Payments         │
        │      Track Revenue            │
        └───────────────────────────────┘
                        │
        ┌───────────────┼───────────────┐
        │               │               │
        ▼               ▼               ▼
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│ SMTP Config  │ │  AWS S3 Keys │ │WhatsApp API  │
│   (Email)    │ │   (Images)   │ │   (Chat)     │
└──────────────┘ └──────────────┘ └──────────────┘
        │               │               │
        ▼               ▼               ▼
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│Confirmation  │ │Service Photos│ │  Instant     │
│   Emails     │ │Event Gallery │ │Notifications │
└──────────────┘ └──────────────┘ └──────────────┘
```

## Quick Reference Commands

### Generate JWT Secret
```bash
# Windows
SETUP_JWT.bat

# Linux/Mac
python generate_jwt_secret.py

# Manual
python -c "import secrets; print(secrets.token_urlsafe(32))"
```

### Check Configuration
```bash
# View current .env
type backend\.env

# Edit .env
notepad backend\.env
```

### Test Configuration
```bash
# Start backend only
cd backend
python -m uvicorn app.main:app --reload

# Check API docs
http://localhost:8000/docs
```

## Troubleshooting Decision Tree

```
┌─────────────────────────────────────┐
│  Application won't start?           │
└─────────────────────────────────────┘
                │
                ▼
        ┌───────────────┐
        │ Check .env    │
        │ file exists?  │
        └───────────────┘
                │
        ┌───────┴───────┐
        │               │
        NO              YES
        │               │
        ▼               ▼
┌──────────────┐  ┌──────────────┐
│Run:          │  │JWT_SECRET    │
│SETUP_JWT.bat │  │configured?   │
└──────────────┘  └──────────────┘
                        │
                ┌───────┴───────┐
                │               │
                NO              YES
                │               │
                ▼               ▼
        ┌──────────────┐  ┌──────────────┐
        │Run:          │  │Check Python  │
        │SETUP_JWT.bat │  │dependencies  │
        └──────────────┘  └──────────────┘
                                │
                                ▼
                        ┌──────────────┐
                        │pip install   │
                        │-r requirements│
                        └──────────────┘
```

## API Keys Checklist

### Before Starting:
- [ ] Python 3.11+ installed
- [ ] Node.js 18+ installed
- [ ] Git installed (optional)

### Minimal Setup (1 minute):
- [ ] Run `SETUP_JWT.bat`
- [ ] Verify `backend/.env` has JWT_SECRET
- [ ] Run `START_HERE.bat`

### Payment Setup (10 minutes):
- [ ] Create Stripe account
- [ ] Get test API key
- [ ] Add to `backend/.env`
- [ ] Test with card 4242 4242 4242 4242

### Email Setup (5 minutes):
- [ ] Enable Gmail 2FA
- [ ] Create App Password
- [ ] Add SMTP settings to `.env`
- [ ] Test booking confirmation

### Image Upload (15 minutes):
- [ ] Create AWS account
- [ ] Create S3 bucket
- [ ] Create IAM user
- [ ] Add credentials to `.env`

## Support Resources

| Issue | Resource |
|-------|----------|
| Quick setup | QUICK_API_SETUP.md |
| Detailed guide | API_KEYS_SETUP_GUIDE.md |
| General help | README.md |
| API reference | API_DOCUMENTATION.md |
| Deployment | DEPLOYMENT.md |

---

**Start with JWT_SECRET, add others as needed!** 🚀
