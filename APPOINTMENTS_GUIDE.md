# Appointments Management Guide

Complete guide for managing customer appointments in the Amrita Henna iOS app.

## Overview

The appointments system allows you to:
- ✅ Create and manage customer appointments
- ✅ Customers can view their appointments by email/phone/booking code
- ✅ Update appointment status and details
- ✅ Generate unique booking codes
- ✅ Track deposit payments and pricing
- ✅ Store design preferences and notes

**Cost: FREE** (uses your existing backend)

---

## How It Works

```
You create appointment → Backend stores it → Customer looks it up → Views details
```

### For Customers (Users):
1. Go to "My Appointments" tab in app
2. Enter email, phone, or booking code
3. View appointment details
4. Contact you if changes needed

### For You (Admin):
1. Open Admin Dashboard (HTML file)
2. Create new appointments
3. View/update/delete appointments
4. Customers automatically see updates

---

## Part 1: Backend Setup (5 minutes)

The backend API already has appointment endpoints built in!

### Start Your Backend

```bash
cd backend
npm start
```

You should see:
```
🚀 Amrita Henna Backend Server Started
=====================================
Port: 3000
```

### Test Appointments API

```bash
# Check if it's working
curl http://localhost:3000/api/appointments

# Should return: {"success":true,"count":0,"appointments":[]}
```

✅ Backend is ready! The appointments are stored in memory for now (see Production Setup below for permanent storage).

---

## Part 2: Admin Dashboard (5 minutes)

### Open the Admin Tool

1. Navigate to: `/backend/admin-tool.html`
2. Open it in your browser (double-click or drag to browser)
3. You'll see the Appointment Manager dashboard

### Create Your First Appointment

1. Click **"Create Appointment"** tab
2. Fill in customer details:
   - **Name:** Jane Doe
   - **Email:** jane@example.com
   - **Phone:** (352) 123-4567
   - **Service:** Bridal Henna
   - **Date:** Select date
   - **Time:** 2:00 PM
   - **Location:** Orlando, FL
   - **Status:** Confirmed
   - **Price:** $350
   - **Deposit Paid:** ✓ Check if paid
3. Add design preferences (optional)
4. Click **"Create Appointment"**

You'll see: `✅ Appointment created! Booking Code: ABC123`

### View & Manage Appointments

1. Click **"View All"** tab
2. Click **"Refresh"** to see all appointments
3. For each appointment you can:
   - **Update Status** - Change between Pending/Confirmed/Completed/Cancelled
   - **Delete** - Remove appointment

---

## Part 3: Customer Experience

### How Customers Find Their Appointment

Customers open the iOS app and:

1. Tap **"My Appointments"** tab (new tab at bottom)
2. Choose search method:
   - **Email** - Enter booking email
   - **Phone** - Enter phone number
   - **Booking Code** - Enter the code you gave them
3. Tap **"Find My Appointments"**
4. See their appointment(s)
5. Tap to view full details

### What Customers See

**Appointment List:**
- Service type and name
- Date and time
- Location
- Status badge (Confirmed, Pending, etc.)

**Appointment Details:**
- Full service information
- Date, time, location
- Price and deposit status
- Design preferences
- Your contact buttons (call/email)
- Booking reference code

---

## Part 4: Real-World Workflow

### Scenario 1: New Bridal Booking

1. **Customer contacts you** via phone/email/form
2. **You confirm details** and agree on date/time/price
3. **You create appointment** in Admin Dashboard:
   - Enter all customer details
   - Set status to "Confirmed"
   - Add price and mark deposit if paid
   - Add any design preferences they mentioned
4. **Tell customer**: "Your booking code is XYZ123. You can view details in our app under 'My Appointments'"
5. **Customer checks app** anytime to see details

### Scenario 2: Customer Wants to View Details

1. **Customer opens app** → "My Appointments"
2. **Enters their email** they used for booking
3. **Sees their appointment** with all details
4. **No questions needed** - all info is there!

### Scenario 3: Date Change

1. **Customer calls** to reschedule
2. **You open Admin Dashboard** → "View All"
3. **Find their appointment**
4. **Click "Update Status"** or create new appointment
5. **Customer refreshes** in app to see update

### Scenario 4: After Completion

1. **Service completed**
2. **You open Admin Dashboard**
3. **Update status** to "Completed"
4. **Customer sees** "Completed" status in app

---

## API Endpoints Reference

### For Customers (Public - No Auth Required)

```bash
# Lookup by email
GET /api/appointments/lookup?email=customer@email.com

# Lookup by phone
GET /api/appointments/lookup?phone=3521234567

# Get by booking code
GET /api/appointments/ABC123
```

### For Admin (Protect These in Production!)

```bash
# Create appointment
POST /api/appointments
Body: {
  "customerName": "Jane Doe",
  "email": "jane@example.com",
  "phone": "(352) 123-4567",
  "serviceType": "Bridal Henna",
  "appointmentDate": "2024-12-20T00:00:00.000Z",
  "appointmentTime": "2:00 PM",
  "location": "Orlando, FL",
  "status": "Confirmed",
  "totalPrice": "$350",
  "depositPaid": true
}

# Update appointment
PUT /api/appointments/ABC123
Body: { "status": "Completed" }

# Delete appointment
DELETE /api/appointments/ABC123

# List all appointments
GET /api/appointments
```

---

## Production Setup

### Current: In-Memory Storage

Right now, appointments are stored in memory. This means:
- ✅ Perfect for testing
- ❌ Data lost when server restarts
- ❌ Not suitable for production

### Option 1: Firebase (Recommended - FREE)

**Why Firebase:**
- ✅ Free for small businesses (50K reads/day)
- ✅ Real-time updates
- ✅ Permanent storage
- ✅ Easy to set up
- ✅ Has admin console

**Setup (20 minutes):**

1. Go to [firebase.google.com](https://firebase.google.com)
2. Create project: "Amrita Henna"
3. Enable Firestore Database
4. Install Firebase Admin SDK:
   ```bash
   cd backend
   npm install firebase-admin
   ```
5. Update `server.js`:
   ```javascript
   // Replace the Map with Firestore
   const admin = require('firebase-admin');
   admin.initializeApp({
     credential: admin.credential.cert(require('./firebase-key.json'))
   });
   const db = admin.firestore();
   const appointmentsRef = db.collection('appointments');
   ```

6. Update endpoints to use Firestore instead of Map

**I can provide the complete Firebase code if you want to use this approach!**

### Option 2: MongoDB Atlas (FREE Tier)

```bash
npm install mongodb
# Connect to MongoDB Atlas (cloud database)
```

### Option 3: PostgreSQL/MySQL

```bash
npm install pg  # or mysql
# Set up database connection
```

### Option 4: JSON File Storage (Quick & Dirty)

```bash
# Store in appointments.json file
# Good for small businesses with < 100 appointments
```

**Let me know which option you prefer, and I'll implement it!**

---

## Security Considerations

### Current Setup (Development)

- ⚠️ **No authentication** on admin endpoints
- ⚠️ **Anyone can create/update/delete** appointments
- ✅ **Perfect for local testing**

### Production Requirements

**You MUST add authentication before deploying!**

Options:
1. **API Key** - Simple password in headers
2. **Admin Login** - Username/password for admin dashboard
3. **Firebase Auth** - Google sign-in for admin
4. **IP Whitelist** - Only allow your IP address

**Recommended: Admin Password**

Add to `.env`:
```env
ADMIN_PASSWORD=your_secret_password_here
```

Update endpoints:
```javascript
function checkAdminAuth(req, res, next) {
  const password = req.headers['x-admin-password'];
  if (password !== process.env.ADMIN_PASSWORD) {
    return res.status(401).json({ error: 'Unauthorized' });
  }
  next();
}

// Protect admin endpoints
app.post('/api/appointments', checkAdminAuth, (req, res) => { ... });
app.put('/api/appointments/:id', checkAdminAuth, (req, res) => { ... });
app.delete('/api/appointments/:id', checkAdminAuth, (req, res) => { ... });
```

Update admin tool to include password:
```javascript
headers: {
  'Content-Type': 'application/json',
  'X-Admin-Password': 'your_password'
}
```

---

## Features & Data Stored

### Appointment Data Structure

```json
{
  "id": "ABC123",                    // Auto-generated booking code
  "customerName": "Jane Doe",
  "email": "jane@example.com",
  "phone": "(352) 123-4567",
  "serviceType": "Bridal Henna",
  "appointmentDate": "2024-12-20T00:00:00.000Z",
  "appointmentTime": "2:00 PM",
  "location": "Orlando, FL",
  "notes": "Additional notes",
  "status": "Confirmed",             // Pending/Confirmed/Completed/Cancelled
  "totalPrice": "$350",
  "depositPaid": true,
  "designPreferences": "Traditional Indian with peacock motifs",
  "estimatedDuration": "3-4 hours",
  "createdAt": "2024-12-09T...",
  "updatedAt": "2024-12-09T..."
}
```

### Status Types

- **Pending** 🟡 - Inquiry received, not confirmed yet
- **Confirmed** 🟢 - Appointment confirmed and scheduled
- **Completed** 🔵 - Service completed
- **Cancelled** 🔴 - Appointment cancelled

---

## Troubleshooting

### "No appointments found"

**Possible causes:**
1. Backend not running → Start with `npm start`
2. Wrong email/phone → Check spelling
3. No appointments created yet → Use admin tool to create one
4. Wrong API URL in iOS app → Check `APIConfig.swift`

**Solutions:**
```bash
# Check backend is running
curl http://localhost:3000/health

# Check appointments exist
curl http://localhost:3000/api/appointments

# Check specific email
curl "http://localhost:3000/api/appointments/lookup?email=jane@example.com"
```

### Admin tool not working

**Check:**
1. Backend server is running on correct port
2. Update API URL in admin tool
3. Check browser console for errors (F12)
4. Try refreshing the page

### Data lost after restart

This is expected with in-memory storage!

**Solution:** Implement Firebase or database storage (see Production Setup above).

---

## Future Enhancements

### Easy Additions:

1. **Email Notifications**
   - Auto-email customer when appointment created
   - Reminder emails 24 hours before
   - Confirmation emails

2. **SMS Notifications**
   - Text reminders via Twilio
   - Booking confirmations

3. **Calendar Integration**
   - Export to Google Calendar
   - iCal format download

4. **Payment Integration**
   - Accept deposit payments in app
   - Stripe/PayPal integration

5. **Photo Upload**
   - Customers upload design inspiration
   - Before/after photos

6. **Availability Calendar**
   - Show your available dates
   - Customers request specific times

**Want any of these? Let me know!**

---

## Deployment Checklist

Before going live:

- [ ] Implement permanent database (Firebase/MongoDB)
- [ ] Add admin authentication
- [ ] Deploy backend to production (Railway/Heroku)
- [ ] Update `APIConfig.swift` with production URL
- [ ] Test all flows end-to-end
- [ ] Set up email notifications (optional)
- [ ] Create admin password
- [ ] Update admin tool with production URL
- [ ] Test from real iPhone (not just simulator)
- [ ] Have a friend test the lookup feature

---

## Summary

✅ **What You Built:**
- Complete appointments system
- Admin dashboard (web-based)
- Customer lookup (3 methods)
- Beautiful appointment details
- Status tracking

✅ **What It Costs:**
- Appointments: $0 (uses your backend)
- Storage: $0 (in-memory) or $0 (Firebase free tier)
- Total: **$0/month**

✅ **Next Steps:**
1. Test creating appointments in admin tool
2. Test lookup in iOS app
3. Choose production database
4. Add authentication
5. Deploy!

---

## Need Help?

**Backend issues:**
- Check `backend/README.md`
- Review server logs in terminal

**iOS app issues:**
- Check Xcode console for errors
- Verify API URL in `APIConfig.swift`

**Want to add features:**
- Email notifications
- Firebase storage
- Authentication
- SMS reminders

**Let me know what you need!** 🎉
