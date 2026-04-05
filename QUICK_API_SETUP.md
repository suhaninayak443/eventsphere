# ⚡ Quick API Keys Setup (5 Minutes)

## 🎯 Minimal Setup to Run EventSphere

You only need **ONE** API key to start: **JWT Secret**

### Step 1: Generate JWT Secret (30 seconds)

Open Command Prompt and run:
```bash
python -c "import secrets; print(secrets.token_urlsafe(32))"
```

Copy the output (looks like: `xK9mP2nQ5rT8wY1zA4bC7dE0fG3hJ6kL`)

### Step 2: Update .env File (1 minute)

Open `backend/.env` and update:
```env
JWT_SECRET=paste-your-generated-secret-here
```

### Step 3: Start Application (30 seconds)
```bash
START_HERE.bat
```

**Done!** Your app is running at http://localhost:3000

---

## 🚀 Optional: Add Payment Processing (10 minutes)

### Get Stripe Test Keys:

1. **Sign up**: https://stripe.com (free, no credit card needed)
2. **Get keys**: Dashboard → Developers → API keys
3. **Copy**: Secret key (starts with `sk_test_`)
4. **Update .env**:
```env
STRIPE_SECRET_KEY=sk_test_your_key_here
```

**Test Cards:**
- Success: `4242 4242 4242 4242`
- Decline: `4000 0000 0000 0002`

---

## 📧 Optional: Add Email Notifications (5 minutes)

### Using Gmail:

1. **Enable 2FA**: https://myaccount.google.com/security
2. **Create App Password**: https://myaccount.google.com/apppasswords
   - App: Mail
   - Device: Other (EventSphere)
3. **Copy** the 16-character password
4. **Update .env**:
```env
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASSWORD=your-app-password
```

---

## 🎨 Optional: Add Image Uploads (15 minutes)

### AWS S3 Setup:

1. **Sign up**: https://aws.amazon.com (free tier available)
2. **Create bucket**: S3 → Create bucket → Name: `eventsphere-yourname`
3. **Create user**: IAM → Users → Add user → Attach `AmazonS3FullAccess`
4. **Copy credentials**: Access Key ID + Secret Access Key
5. **Update .env**:
```env
AWS_ACCESS_KEY_ID=AKIA...
AWS_SECRET_ACCESS_KEY=wJal...
AWS_BUCKET_NAME=eventsphere-yourname
AWS_REGION=us-east-1
```

---

## 📋 Complete .env Template

```env
# REQUIRED - Generate with: python -c "import secrets; print(secrets.token_urlsafe(32))"
JWT_SECRET=your-generated-secret-here
JWT_ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30

# OPTIONAL - Stripe for payments
STRIPE_SECRET_KEY=sk_test_your_key_here
STRIPE_WEBHOOK_SECRET=whsec_your_secret_here

# OPTIONAL - AWS S3 for images
AWS_ACCESS_KEY_ID=AKIA...
AWS_SECRET_ACCESS_KEY=wJal...
AWS_BUCKET_NAME=eventsphere-yourname
AWS_REGION=us-east-1

# OPTIONAL - Email notifications
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASSWORD=your-app-password

# DATABASE (default is fine)
DATABASE_URL=sqlite:///./eventsphere.db
```

---

## 🔍 What Each Key Does

| Key | Purpose | Required? | Free? |
|-----|---------|-----------|-------|
| JWT_SECRET | User authentication | ✅ Yes | ✅ Yes |
| STRIPE_SECRET_KEY | Payment processing | ❌ No | ✅ Yes (test mode) |
| AWS Keys | Image uploads | ❌ No | ✅ Yes (free tier) |
| SMTP | Email notifications | ❌ No | ✅ Yes (Gmail) |

---

## ✅ Quick Test

After setup, test your configuration:

```bash
# 1. Start the app
START_HERE.bat

# 2. Open browser
http://localhost:3000

# 3. Register an account
Click "Register" → Fill form → Submit

# 4. If successful, you're all set! 🎉
```

---

## 🆘 Common Issues

**"Could not validate credentials"**
→ JWT_SECRET not set or incorrect in .env

**"Stripe error"**
→ STRIPE_SECRET_KEY missing or invalid (optional, can skip)

**"Email not sending"**
→ SMTP settings incorrect (optional, can skip)

**"Port already in use"**
→ Close other apps using port 8000 or 3000

---

## 📚 Need More Details?

See **API_KEYS_SETUP_GUIDE.md** for complete step-by-step instructions with screenshots and troubleshooting.

---

**Start with just JWT_SECRET, add others later as needed!** 🚀
