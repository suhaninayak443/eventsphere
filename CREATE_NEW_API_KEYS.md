# Create New reCAPTCHA API Keys for Live Server

## Step 1: Open Google reCAPTCHA Admin
The page should have opened in your browser. If not, go to:
https://www.google.com/recaptcha/admin/create

## Step 2: Fill in the Form

### Label:
```
EventSphere Live Server
```

### reCAPTCHA Type:
- Select: ✅ **reCAPTCHA v2**
- Choose: ✅ **"I'm not a robot" Checkbox**

### Domains:
Add these domains (one per line):
```
localhost
127.0.0.1
```

**For Live Server, also add:**
```
YOUR_IP_ADDRESS
YOUR_DOMAIN.com
```

Example if using ngrok or similar:
```
abc123.ngrok.io
```

### Accept Terms:
- ✅ Check "Accept the reCAPTCHA Terms of Service"

## Step 3: Click "Submit"

## Step 4: Copy Your Keys

You'll get two keys:

1. **Site Key** (Public - goes in frontend)
2. **Secret Key** (Private - goes in backend)

## Step 5: Provide Keys to Me

Once you have both keys, paste them here and I'll:
1. Update all frontend files (Login.jsx, Register.jsx)
2. Update backend file (auth.py)
3. Set up live server configuration
4. Start the application

---

## Live Server Options

### Option 1: Local Network Access
- I'll configure the app to run on your local IP
- Accessible from other devices on your network

### Option 2: ngrok (Internet Access)
- Install ngrok: https://ngrok.com/download
- I'll set up ngrok tunneling
- Accessible from anywhere on the internet

### Option 3: Deploy to Cloud
- Deploy to services like Vercel, Netlify, or Heroku
- Permanent public URL

---

**Ready?** Get your new keys and tell me which live server option you prefer!
