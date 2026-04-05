# How to Get Your Own reCAPTCHA API Keys

## Step-by-Step Guide

### 1. Go to Google reCAPTCHA Admin Console
Visit: https://www.google.com/recaptcha/admin/create

### 2. Fill in the Registration Form

**Label:** 
```
EventSphere App
```

**reCAPTCHA Type:**
- Select: ✅ **reCAPTCHA v2**
- Choose: ✅ **"I'm not a robot" Checkbox**

**Domains:**
Add these domains (one per line):
```
localhost
127.0.0.1
```

For production, also add:
```
yourdomain.com
www.yourdomain.com
```

**Owners:**
- Your Google account email will be added automatically

**Accept Terms:**
- ✅ Check "Accept the reCAPTCHA Terms of Service"

### 3. Click "Submit"

### 4. Copy Your Keys

You'll see two keys:

**Site Key** (Public key - goes in frontend)
```
Example: 6LcXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
```

**Secret Key** (Private key - goes in backend)
```
Example: 6LcYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY
```

---

## What to Do Next

Once you have your keys, I'll update:
1. Frontend files (Login.jsx, Register.jsx) with your Site Key
2. Backend file (auth.py) with your Secret Key
3. Enable real CAPTCHA verification

---

## Current Status

Right now, the app uses Google's TEST keys:
- Site Key: `6LeIxAcTAAAAAJcZVRqyHh71UMIEGNQ_MXjiZKhI`
- These always pass validation (for development only)

---

## Ready to Update?

After you get your keys from Google, tell me:
1. Your Site Key (public)
2. Your Secret Key (private)

And I'll update all the files automatically!
