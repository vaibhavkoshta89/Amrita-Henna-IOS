# SendGrid Integration Setup Guide

Complete guide to set up the Amrita Henna contact form with SendGrid email delivery.

## Overview

Your iOS app now sends contact form submissions (with images) to a backend API, which forwards them to your email using SendGrid.

**Architecture:**
```
iOS App → Backend API → SendGrid → Your Email (amritahenna@gmail.com)
```

---

## Part 1: SendGrid Setup (15 minutes)

### Step 1: Create SendGrid Account

1. Go to [sendgrid.com/free](https://sendgrid.com/free)
2. Sign up with your email (amritahenna@gmail.com)
3. Verify your email address
4. Complete the sign-up form

**Free Tier:** 100 emails/day (3,000/month) - FREE forever

### Step 2: Verify Your Sender Email

⚠️ **IMPORTANT:** SendGrid requires sender verification before sending emails.

1. Log into SendGrid dashboard
2. Go to **Settings** → **Sender Authentication**
3. Click **Verify a Single Sender**
4. Fill in the form:
   - **From Name:** Amrita Henna
   - **From Email:** amritahenna@gmail.com
   - **Reply To:** amritahenna@gmail.com
   - **Company:** Amrita Henna
   - **Address:** Your business address
5. Click **Create**
6. Check your email for verification link
7. Click the verification link

✅ You should see "Verified" status in SendGrid dashboard

### Step 3: Create API Key

1. Go to **Settings** → **API Keys**
2. Click **Create API Key**
3. Enter name: `Amrita-Henna-iOS-App`
4. Select **Full Access** (or Restricted Access with Mail Send permission)
5. Click **Create & View**
6. **COPY THE API KEY** - you won't see it again!
   - Format: `SG.xxxxxxxxxxx....`
7. Save it somewhere safe (you'll use it in Step 2)

---

## Part 2: Backend Setup (20 minutes)

### Step 1: Install Node.js

**Check if you have Node.js:**
```bash
node --version
```

If you don't have it:
- **Mac:** Download from [nodejs.org](https://nodejs.org) or use `brew install node`
- **Windows:** Download from [nodejs.org](https://nodejs.org)

### Step 2: Install Backend Dependencies

Open Terminal and navigate to backend folder:

```bash
cd /path/to/Amrita-Henna-IOS/backend
npm install
```

This installs:
- Express (web server)
- SendGrid SDK
- File upload handling
- CORS support

### Step 3: Configure Environment Variables

Create `.env` file in the `backend` folder:

```bash
cp .env.example .env
```

Edit `.env` file with your actual values:

```env
SENDGRID_API_KEY=SG.your_actual_api_key_from_step_3_above
SENDER_EMAIL=amritahenna@gmail.com
RECIPIENT_EMAIL=amritahenna@gmail.com
PORT=3000
```

⚠️ **Important:**
- `SENDER_EMAIL` must match the verified email from SendGrid
- `RECIPIENT_EMAIL` is where you'll receive contact forms
- Never share or commit your API key to Git!

### Step 4: Test the Backend

Start the server:

```bash
npm start
```

You should see:
```
🚀 Amrita Henna Backend Server Started
=====================================
Port: 3000
SendGrid: ✅ Configured
Recipient: amritahenna@gmail.com
Sender: amritahenna@gmail.com
```

Test health endpoint:
```bash
curl http://localhost:3000/health
```

Expected response:
```json
{"status":"ok","message":"Amrita Henna API is running"}
```

✅ If you see this, your backend is working!

---

## Part 3: iOS App Configuration (5 minutes)

### Update API URL in iOS App

1. Open Xcode project
2. Open `Amrita-Henna-IOS/Models/APIConfig.swift`
3. For **local testing** (backend running on your Mac):
   ```swift
   static let baseURL = "http://localhost:3000"
   ```

4. For **production** (after deploying backend):
   ```swift
   static let baseURL = "https://your-deployed-backend-url.com"
   ```

### Build and Run

1. Build the app in Xcode (⌘ + B)
2. Run on simulator or device (⌘ + R)
3. Navigate to Contact tab
4. Tap "Send Us a Message"
5. Fill out the form and add images
6. Tap "SEND"

✅ You should receive an email at amritahenna@gmail.com with all the form data and image attachments!

---

## Part 4: Deploy Backend (Production)

For production, deploy your backend to a hosting service. Here are the easiest options:

### Option A: Railway.app (Recommended - Free)

1. Go to [railway.app](https://railway.app)
2. Sign up with GitHub
3. Click **New Project** → **Deploy from GitHub repo**
4. Select your repository
5. Add environment variables in Railway dashboard:
   - `SENDGRID_API_KEY`
   - `SENDER_EMAIL`
   - `RECIPIENT_EMAIL`
6. Railway will auto-deploy and give you a URL like:
   `https://amrita-henna-api-production.up.railway.app`
7. Update `APIConfig.swift` in iOS app with this URL
8. Rebuild and submit to App Store

### Option B: Heroku

1. Install [Heroku CLI](https://devcenter.heroku.com/articles/heroku-cli)
2. Login: `heroku login`
3. Create app:
   ```bash
   cd backend
   heroku create amrita-henna-api
   ```
4. Set environment variables:
   ```bash
   heroku config:set SENDGRID_API_KEY=your_key
   heroku config:set SENDER_EMAIL=amritahenna@gmail.com
   heroku config:set RECIPIENT_EMAIL=amritahenna@gmail.com
   ```
5. Deploy:
   ```bash
   git push heroku main
   ```
6. Your API will be at: `https://amrita-henna-api.herokuapp.com`

### Option C: Vercel

1. Install Vercel CLI: `npm i -g vercel`
2. Run `vercel` in backend directory
3. Add environment variables in Vercel dashboard
4. Deploy with `vercel --prod`

---

## Testing the Complete Flow

### Test 1: Backend Health Check

```bash
curl https://your-deployed-url/health
```

### Test 2: Submit Form from iOS App

1. Fill out contact form
2. Add 2-3 test images
3. Submit
4. Check your email (amritahenna@gmail.com)
5. You should receive email with:
   - All form fields
   - Image attachments
   - Nice HTML formatting

### Test 3: Check SendGrid Activity

1. Go to SendGrid dashboard
2. Click **Activity** in left menu
3. See all sent emails
4. Click on an email to see details

---

## Cost Breakdown

### SendGrid Free Tier
- ✅ 100 emails/day = 3,000/month
- ✅ **FREE forever**
- ✅ No credit card required

### Hosting (Backend)
- ✅ **Railway:** 500 hours/month free ($5/month after)
- ✅ **Heroku:** Free tier (sleeps after 30min inactivity)
- ✅ **Vercel:** Free for hobby projects

**Total Cost: $0/month** for your business volume!

---

## Troubleshooting

### Problem: "Sender not verified" error

**Solution:**
1. Go to SendGrid → Settings → Sender Authentication
2. Make sure your email shows "Verified"
3. Use the exact verified email in `.env` file

### Problem: Backend not connecting

**Solution:**
1. Check backend is running: `curl http://localhost:3000/health`
2. Check firewall isn't blocking port 3000
3. For iOS Simulator, use `http://localhost:3000`
4. For physical device, use your Mac's IP address

### Problem: Images not attaching

**Solution:**
1. Check image file sizes (max 10MB each)
2. Check you have max 10 images
3. Look at backend logs for errors
4. Ensure images are JPEG format

### Problem: Email not arriving

**Solution:**
1. Check spam/junk folder
2. Check SendGrid Activity Feed for delivery status
3. Verify sender email is correct
4. Check SendGrid account isn't suspended

---

## Monitoring & Maintenance

### View Sent Emails
- Go to SendGrid dashboard → Activity
- See all emails, delivery status, opens, clicks

### Check Backend Logs
```bash
# Local
npm start  # See logs in terminal

# Heroku
heroku logs --tail

# Railway
Check logs in Railway dashboard
```

### Update Backend
1. Make changes to `server.js`
2. Test locally
3. Deploy:
   ```bash
   git push heroku main  # Heroku
   # or
   vercel --prod  # Vercel
   # or Railway auto-deploys from GitHub
   ```

---

## Security Best Practices

✅ **Do:**
- Keep `.env` file secret
- Use environment variables for secrets
- Enable HTTPS in production
- Monitor SendGrid usage

❌ **Don't:**
- Commit `.env` file to Git
- Share API keys
- Expose API keys in iOS app
- Use API key directly from frontend

---

## Support

### SendGrid Support
- Docs: [docs.sendgrid.com](https://docs.sendgrid.com)
- Support: [support.sendgrid.com](https://support.sendgrid.com)

### Backend Issues
- Check `backend/README.md`
- Review server logs
- Test with `curl` commands

### Need Help?
Check the logs:
1. iOS app: Xcode console
2. Backend: Terminal/hosting dashboard
3. SendGrid: Activity Feed

---

## Next Steps

1. ✅ Set up SendGrid account
2. ✅ Configure backend with API key
3. ✅ Test locally
4. ✅ Deploy backend to production
5. ✅ Update iOS app with production URL
6. ✅ Submit app to App Store
7. ✅ Monitor emails coming in!

---

**Congratulations! 🎉**

Your Amrita Henna iOS app now has a fully functional contact form that delivers messages with images directly to your email, completely free for your business volume!
