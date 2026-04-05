# 🔑 API Keys Setup Guide for EventSphere

This guide will walk you through obtaining and configuring all API keys needed for EventSphere.

## 📋 Required API Keys

1. **JWT Secret** (Required) - For authentication
2. **Stripe** (Optional) - For payment processing
3. **AWS S3** (Optional) - For media uploads
4. **Email SMTP** (Optional) - For notifications
5. **WhatsApp API** (Optional) - For WhatsApp notifications

---

## 1. 🔐 JWT Secret Key (REQUIRED)

### What is it?
A secret key used to sign and verify JWT tokens for user authentication.

### How to Generate:

**Option A: Using Python (Recommended)**
```bash
python -c "import secrets; print(secrets.token_urlsafe(32))"
```

**Option B: Using OpenSSL**
```bash
openssl rand -base64 32
```

**Option C: Online Generator**
Visit: https://randomkeygen.com/ and copy a "Fort Knox Password"

### Configuration:
```env
# In backend/.env
JWT_SECRET=your-generated-secret-key-here
JWT_ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30
```

**Example:**
```env
JWT_SECRET=xK9mP2nQ5rT8wY1zA4bC7dE0fG3hJ6kL9mN2pQ5sT8vW
JWT_ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30
```

---

## 2. 💳 Stripe API Keys (For Payments)

### What is it?
Stripe processes credit card payments securely.

### Step-by-Step Setup:

#### Step 1: Create Stripe Account
1. Go to https://stripe.com
2. Click "Start now" or "Sign up"
3. Fill in your details:
   - Email address
   - Full name
   - Country
   - Password
4. Verify your email

#### Step 2: Get Test API Keys
1. Login to Stripe Dashboard: https://dashboard.stripe.com
2. Click "Developers" in the left sidebar
3. Click "API keys"
4. You'll see two keys:
   - **Publishable key** (starts with `pk_test_`)
   - **Secret key** (starts with `sk_test_`)
5. Click "Reveal test key" to see the secret key
6. Copy both keys

#### Step 3: Get Webhook Secret
1. In Stripe Dashboard, go to "Developers" → "Webhooks"
2. Click "+ Add endpoint"
3. Enter endpoint URL: `https://yourdomain.com/api/v1/payments/webhook`
   - For local testing: `http://localhost:8000/api/v1/payments/webhook`
4. Select events to listen to:
   - `payment_intent.succeeded`
   - `payment_intent.payment_failed`
5. Click "Add endpoint"
6. Copy the "Signing secret" (starts with `whsec_`)

#### Step 4: Configure in .env
```env
# In backend/.env
STRIPE_SECRET_KEY=sk_test_51Abc123...your_key_here
STRIPE_WEBHOOK_SECRET=whsec_abc123...your_secret_here
```

### Testing Stripe:
Use these test card numbers:
- **Success**: 4242 4242 4242 4242
- **Decline**: 4000 0000 0000 0002
- **Requires Auth**: 4000 0025 0000 3155
- Any future expiry date (e.g., 12/34)
- Any 3-digit CVC

### Production Keys:
1. Complete Stripe account verification
2. Go to "Developers" → "API keys"
3. Toggle from "Test mode" to "Live mode"
4. Copy the live keys (start with `pk_live_` and `sk_live_`)

---

## 3. ☁️ AWS S3 API Keys (For Media Storage)

### What is it?
Amazon S3 stores uploaded images and files.

### Step-by-Step Setup:

#### Step 1: Create AWS Account
1. Go to https://aws.amazon.com
2. Click "Create an AWS Account"
3. Fill in:
   - Email address
   - Password
   - AWS account name
4. Choose "Personal" account type
5. Enter payment information (free tier available)
6. Verify phone number
7. Select "Basic support - Free"

#### Step 2: Create S3 Bucket
1. Login to AWS Console: https://console.aws.amazon.com
2. Search for "S3" in the search bar
3. Click "Create bucket"
4. Configure:
   - **Bucket name**: `eventsphere-media-yourname` (must be globally unique)
   - **Region**: Choose closest to you (e.g., `us-east-1`)
   - **Block Public Access**: Uncheck (for public images)
5. Click "Create bucket"

#### Step 3: Configure CORS
1. Click on your bucket name
2. Go to "Permissions" tab
3. Scroll to "Cross-origin resource sharing (CORS)"
4. Click "Edit" and paste:
```json
[
    {
        "AllowedHeaders": ["*"],
        "AllowedMethods": ["GET", "PUT", "POST", "DELETE"],
        "AllowedOrigins": ["*"],
        "ExposeHeaders": []
    }
]
```
5. Click "Save changes"

#### Step 4: Create IAM User
1. Search for "IAM" in AWS Console
2. Click "Users" → "Add users"
3. User name: `eventsphere-app`
4. Select "Access key - Programmatic access"
5. Click "Next: Permissions"
6. Click "Attach existing policies directly"
7. Search and select: `AmazonS3FullAccess`
8. Click "Next" → "Next" → "Create user"
9. **IMPORTANT**: Copy the credentials:
   - **Access key ID** (starts with `AKIA...`)
   - **Secret access key** (only shown once!)

#### Step 5: Configure in .env
```env
# In backend/.env
AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE
AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
AWS_BUCKET_NAME=eventsphere-media-yourname
AWS_REGION=us-east-1
```

---

## 4. 📧 Email SMTP Configuration (For Notifications)

### Option A: Gmail (Easiest)

#### Step 1: Enable 2-Factor Authentication
1. Go to https://myaccount.google.com/security
2. Enable "2-Step Verification"

#### Step 2: Create App Password
1. Go to https://myaccount.google.com/apppasswords
2. Select app: "Mail"
3. Select device: "Other (Custom name)"
4. Enter: "EventSphere"
5. Click "Generate"
6. Copy the 16-character password (e.g., `abcd efgh ijkl mnop`)

#### Step 3: Configure in .env
```env
# In backend/.env
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASSWORD=abcd efgh ijkl mnop
```

### Option B: SendGrid (Recommended for Production)

#### Step 1: Create SendGrid Account
1. Go to https://sendgrid.com
2. Click "Start for Free"
3. Fill in details and verify email

#### Step 2: Create API Key
1. Login to SendGrid Dashboard
2. Go to "Settings" → "API Keys"
3. Click "Create API Key"
4. Name: "EventSphere"
5. Select "Full Access"
6. Click "Create & View"
7. Copy the API key (starts with `SG.`)

#### Step 3: Configure in .env
```env
# In backend/.env
SMTP_HOST=smtp.sendgrid.net
SMTP_PORT=587
SMTP_USER=apikey
SMTP_PASSWORD=SG.your-api-key-here
```

### Option C: Mailgun

1. Sign up at https://mailgun.com
2. Get SMTP credentials from dashboard
3. Configure:
```env
SMTP_HOST=smtp.mailgun.org
SMTP_PORT=587
SMTP_USER=postmaster@your-domain.mailgun.org
SMTP_PASSWORD=your-mailgun-password
```

---

## 5. 📱 WhatsApp API (Optional)

### Option A: Twilio WhatsApp API

#### Step 1: Create Twilio Account
1. Go to https://www.twilio.com/try-twilio
2. Sign up for free account
3. Verify phone number

#### Step 2: Get WhatsApp Sandbox
1. In Twilio Console, go to "Messaging" → "Try it out" → "Send a WhatsApp message"
2. Follow instructions to join sandbox
3. Get credentials:
   - Account SID
   - Auth Token

#### Step 3: Configure in .env
```env
# In backend/.env
WHATSAPP_API_KEY=your-twilio-auth-token
TWILIO_ACCOUNT_SID=your-account-sid
TWILIO_PHONE_NUMBER=whatsapp:+14155238886
```

### Option B: WhatsApp Business API
1. Apply at https://business.whatsapp.com/products/business-platform
2. Requires business verification
3. More complex setup but official

---

## 📝 Complete .env File Example

Here's what your `backend/.env` file should look like:

```env
# ============================================
# DATABASE
# ============================================
DATABASE_URL=sqlite:///./eventsphere.db
# For PostgreSQL: postgresql://user:password@localhost:5432/eventsphere_db

# ============================================
# REDIS (Optional - for caching)
# ============================================
REDIS_URL=redis://localhost:6379

# ============================================
# JWT AUTHENTICATION (REQUIRED)
# ============================================
JWT_SECRET=xK9mP2nQ5rT8wY1zA4bC7dE0fG3hJ6kL9mN2pQ5sT8vW
JWT_ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30

# ============================================
# STRIPE PAYMENT (Optional)
# ============================================
STRIPE_SECRET_KEY=sk_test_51Abc123...your_key_here
STRIPE_WEBHOOK_SECRET=whsec_abc123...your_secret_here

# ============================================
# AWS S3 STORAGE (Optional)
# ============================================
AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE
AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
AWS_BUCKET_NAME=eventsphere-media-yourname
AWS_REGION=us-east-1

# ============================================
# EMAIL NOTIFICATIONS (Optional)
# ============================================
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASSWORD=your-app-password-here

# ============================================
# WHATSAPP NOTIFICATIONS (Optional)
# ============================================
WHATSAPP_API_KEY=your-whatsapp-api-key
TWILIO_ACCOUNT_SID=your-twilio-sid
TWILIO_PHONE_NUMBER=whatsapp:+14155238886
```

---

## 🚀 Quick Start (Minimal Setup)

To run the application immediately, you only need:

### 1. Generate JWT Secret
```bash
python -c "import secrets; print(secrets.token_urlsafe(32))"
```

### 2. Update backend/.env
```env
DATABASE_URL=sqlite:///./eventsphere.db
JWT_SECRET=your-generated-secret-here
JWT_ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30
```

### 3. Start the Application
```bash
START_HERE.bat
```

**That's it!** The app will work without Stripe, AWS, or email configured. You can add those later.

---

## 🔒 Security Best Practices

### ✅ DO:
- ✅ Keep API keys in `.env` file (never commit to Git)
- ✅ Use different keys for development and production
- ✅ Rotate keys regularly (every 90 days)
- ✅ Use environment variables in production
- ✅ Limit API key permissions to minimum required
- ✅ Monitor API usage for unusual activity

### ❌ DON'T:
- ❌ Commit `.env` file to Git
- ❌ Share API keys in public forums
- ❌ Use production keys in development
- ❌ Hardcode keys in source code
- ❌ Use the same JWT secret across projects
- ❌ Share AWS root account credentials

---

## 🧪 Testing Your Configuration

### Test JWT Authentication:
```bash
# Start backend
cd backend
python -m uvicorn app.main:app --reload

# In another terminal, test registration
curl -X POST http://localhost:8000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "username": "testuser",
    "password": "test123",
    "role": "organizer"
  }'
```

### Test Stripe (if configured):
1. Go to http://localhost:3000
2. Create a booking
3. Use test card: 4242 4242 4242 4242
4. Check Stripe Dashboard for payment

### Test Email (if configured):
1. Create a booking
2. Check your email for confirmation
3. Check backend logs for email sending status

---

## 🆘 Troubleshooting

### JWT Secret Issues:
```
Error: "Could not validate credentials"
Solution: Make sure JWT_SECRET is set in .env and matches between requests
```

### Stripe Issues:
```
Error: "No API key provided"
Solution: Check STRIPE_SECRET_KEY in .env starts with sk_test_ or sk_live_
```

### AWS S3 Issues:
```
Error: "Access Denied"
Solution: Check IAM user has S3 permissions and bucket name is correct
```

### Email Issues:
```
Error: "Authentication failed"
Solution: For Gmail, use App Password, not regular password
```

---

## 📚 Additional Resources

- **Stripe Docs**: https://stripe.com/docs/api
- **AWS S3 Docs**: https://docs.aws.amazon.com/s3/
- **SendGrid Docs**: https://docs.sendgrid.com/
- **Twilio Docs**: https://www.twilio.com/docs/whatsapp

---

## ✅ Checklist

Before going to production:

- [ ] Generate strong JWT secret
- [ ] Set up Stripe live keys
- [ ] Configure production database (PostgreSQL)
- [ ] Set up AWS S3 bucket with proper permissions
- [ ] Configure email service (SendGrid recommended)
- [ ] Set up monitoring and logging
- [ ] Enable HTTPS/SSL
- [ ] Set up backup strategy
- [ ] Configure rate limiting
- [ ] Review security settings

---

**Need Help?** Check the documentation files or open an issue on GitHub!

Happy Building! 🚀
