# Quick Start - Amrita Henna Contact Form

Get your contact form working in **30 minutes**!

## What You Get

✅ Contact form in iOS app
✅ Email delivery with SendGrid
✅ Image attachments (up to 10 images)
✅ Beautiful HTML emails
✅ **100% FREE** for your volume (3,000 emails/month)

---

## Quick Setup (30 minutes)

### 1. SendGrid Setup (10 min)

```bash
# Go to sendgrid.com and sign up
# Verify your sender email (amritahenna@gmail.com)
# Create API key
# Copy the API key (SG.xxxxx...)
```

### 2. Backend Setup (10 min)

```bash
# Install dependencies
cd backend
npm install

# Configure
cp .env.example .env
# Edit .env with your SendGrid API key

# Start server
npm start
```

### 3. Test (5 min)

```bash
# In browser or terminal
curl http://localhost:3000/health

# Should return: {"status":"ok",...}
```

### 4. Run iOS App (5 min)

```bash
# Open Xcode
# Build and run app (⌘ + R)
# Go to Contact tab → "Send Us a Message"
# Fill form, add images, submit
# Check your email! 📧
```

---

## For Production

### Deploy Backend

**Railway (Recommended):**
1. Go to [railway.app](https://railway.app)
2. Connect GitHub repo
3. Add environment variables
4. Deploy (auto)
5. Get URL: `https://xxx.railway.app`

### Update iOS App

```swift
// In APIConfig.swift
static let baseURL = "https://your-railway-url.railway.app"
```

Build → Submit to App Store → Done! 🎉

---

## Full Setup Guide

For detailed instructions, see: **SENDGRID_SETUP_GUIDE.md**

---

## Support

**Contact form not working?**

1. Check backend logs: `npm start` output
2. Check SendGrid Activity Feed
3. See SENDGRID_SETUP_GUIDE.md troubleshooting section

**Still stuck?**

- Backend docs: `backend/README.md`
- SendGrid docs: [docs.sendgrid.com](https://docs.sendgrid.com)

---

## What Happens When User Submits Form?

```
User fills form
     ↓
Adds images (up to 10)
     ↓
Taps "SEND"
     ↓
iOS app → Backend API
     ↓
Backend → SendGrid
     ↓
Email arrives at amritahenna@gmail.com
     ↓
You receive beautiful email with:
- Customer details
- Message
- Image attachments
```

**Time:** Usually < 10 seconds
**Cost:** $0/month for your volume
**Reliability:** 99.9% uptime

---

**That's it! You're ready to receive contact forms! 📱✉️**
