# CAPTCHA Authentication Setup Complete! 🎉

## What Changed

Password authentication has been replaced with Google reCAPTCHA v2 on both login and register pages.

### Frontend Changes:
- **Login Page**: Removed password field, added reCAPTCHA widget
- **Register Page**: Removed password and username fields, added reCAPTCHA widget
- **AuthContext**: Updated to send captcha tokens instead of passwords

### Backend Changes:
- **Auth Endpoints**: Now verify CAPTCHA tokens instead of passwords
- **User Registration**: Generates random secure passwords internally
- **Login**: Only requires email + valid CAPTCHA

## How to Run

### Option 1: Use the Batch File (Easiest)
```bash
start_servers.bat
```
This will:
1. Start the backend server on http://localhost:8000
2. Start the frontend server on http://localhost:5173
3. Automatically open your browser

### Option 2: Manual Start
```bash
# Terminal 1 - Backend
cd backend
python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# Terminal 2 - Frontend
cd frontend
npm run dev
```

Then open: http://localhost:5173

## Testing the CAPTCHA

The app uses Google's test reCAPTCHA keys that always pass validation:
- **Site Key**: `6LeIxAcTAAAAAJcZVRqyHh71UMIEGNQ_MXjiZKhI`
- **Secret Key**: Test key (always validates)

### To Test:
1. Go to http://localhost:5173
2. Click "Register" or "Login"
3. Fill in the form fields
4. Complete the CAPTCHA (just check the box)
5. Submit the form

## Production Setup

For production, you need real reCAPTCHA keys:

1. Get keys from: https://www.google.com/recaptcha/admin
2. Update the site key in:
   - `frontend/src/pages/Login.jsx` (line with `data-sitekey`)
   - `frontend/src/pages/Register.jsx` (line with `data-sitekey`)
3. Update backend verification in `backend/app/api/v1/auth.py`:
   - Uncomment the production code in `verify_captcha()` function
   - Add your secret key
   - Install `requests` library: `pip install requests`

## Features

- ✅ No password required for login/register
- ✅ CAPTCHA prevents bot registrations
- ✅ Secure random passwords generated internally
- ✅ Email-based authentication
- ✅ Works with existing user roles and permissions

## Notes

- Users only need their email and CAPTCHA to login
- Passwords are still stored (randomly generated) for database compatibility
- CAPTCHA tokens are verified on each login/register attempt
- Test keys work for development but won't work in production
