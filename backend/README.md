# Amrita Henna Backend API

Backend service for handling contact form submissions with image attachments via SendGrid.

## Features

- ✅ Receive contact form data from iOS app
- ✅ Handle up to 10 image attachments (10MB each)
- ✅ Send emails via SendGrid with attachments
- ✅ Beautiful HTML email formatting
- ✅ Error handling and validation

## Prerequisites

- Node.js 14+ installed
- SendGrid account (free tier works)
- Verified sender email in SendGrid

## Setup Instructions

### 1. Install Dependencies

```bash
cd backend
npm install
```

### 2. Configure SendGrid

1. Go to [SendGrid](https://sendgrid.com) and create a free account
2. Verify your sender email address (amritahenna@gmail.com or your domain)
3. Create an API key:
   - Go to Settings → API Keys
   - Click "Create API Key"
   - Select "Full Access" (or "Restricted Access" with Mail Send permissions)
   - Copy the API key (you won't see it again!)

### 3. Configure Environment Variables

```bash
cp .env.example .env
```

Edit `.env` file with your credentials:

```env
SENDGRID_API_KEY=SG.your_actual_api_key_here
SENDER_EMAIL=amritahenna@gmail.com
RECIPIENT_EMAIL=amritahenna@gmail.com
PORT=3000
```

**Important:**
- `SENDER_EMAIL` must be verified in SendGrid
- `RECIPIENT_EMAIL` is where you'll receive contact forms

### 4. Start the Server

**Development (with auto-reload):**
```bash
npm run dev
```

**Production:**
```bash
npm start
```

The server will start on `http://localhost:3000`

### 5. Test the API

```bash
curl http://localhost:3000/health
```

Should return:
```json
{"status":"ok","message":"Amrita Henna API is running"}
```

## API Endpoints

### Health Check
```
GET /health
```

### Submit Contact Form
```
POST /api/contact
```

**Form Data:**
- `firstName` (required)
- `lastName` (required)
- `email` (required)
- `phone` (required)
- `message` (required)
- `inquiryType` (optional)
- `images[]` (optional, max 10 files, 10MB each)

**Response:**
```json
{
  "success": true,
  "message": "Thank you! We will get back to you as soon as possible.",
  "submittedAt": "2024-12-08T21:30:00.000Z"
}
```

## Deployment Options

### Option 1: Heroku (Free/Paid)
1. Create Heroku account
2. Install Heroku CLI
3. Deploy:
```bash
heroku create amrita-henna-api
heroku config:set SENDGRID_API_KEY=your_key
heroku config:set SENDER_EMAIL=amritahenna@gmail.com
heroku config:set RECIPIENT_EMAIL=amritahenna@gmail.com
git push heroku main
```

### Option 2: Railway (Free Tier)
1. Go to [Railway.app](https://railway.app)
2. Connect your GitHub repo
3. Add environment variables in Railway dashboard
4. Deploy automatically

### Option 3: Vercel (Serverless)
1. Go to [Vercel.com](https://vercel.com)
2. Import your project
3. Set environment variables
4. Deploy

### Option 4: AWS Lambda (Free Tier)
- More complex but highly scalable
- Use AWS API Gateway + Lambda

## Cost Breakdown

### SendGrid Free Tier
- 100 emails/day = 3,000/month
- **FREE forever**

### Hosting
- **Heroku:** Free tier (sleeps after 30min inactivity)
- **Railway:** Free tier with 500 hours/month
- **Vercel:** Free for hobby projects
- **AWS Lambda:** 1M requests free/month

**Total Cost: $0/month** for small businesses like Amrita Henna!

## Troubleshooting

### "Sender not verified" Error
- Go to SendGrid → Settings → Sender Authentication
- Verify your sender email address
- Use the exact verified email in `.env`

### "Invalid API Key" Error
- Check your API key is correct
- Ensure no extra spaces in `.env` file
- Create a new API key if needed

### Images Not Attaching
- Check file size (max 10MB per image)
- Ensure images are sent as multipart/form-data
- Check iOS app is sending files correctly

## Security Notes

- ✅ Never commit `.env` file to Git
- ✅ Use environment variables for secrets
- ✅ API key has limited permissions
- ✅ File size limits enforced
- ✅ Only image files accepted
- ✅ CORS enabled for your iOS app

## Support

For issues, check:
1. Server logs for errors
2. SendGrid Activity Feed (see if emails were sent)
3. Environment variables are set correctly
4. Sender email is verified
