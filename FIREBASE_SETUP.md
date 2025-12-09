# Firebase Setup Guide for Amrita Henna iOS App

This guide walks you through setting up Firebase for contact form submissions with email notifications.

## Overview

The contact form now uses Firebase for:
- **Firebase Storage**: Image uploads from contact forms
- **Firebase Cloud Functions**: Backend logic for processing form submissions
- **Firebase Firestore**: Storing contact form submissions
- **SendGrid (via Cloud Functions)**: Sending email notifications

## Prerequisites

- Xcode installed
- Node.js 18 or higher installed
- Firebase CLI installed: `npm install -g firebase-tools`
- A Google/Firebase account
- SendGrid account (free tier works fine)

---

## Part 1: Firebase Project Setup

### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"**
3. Enter project name: `amrita-henna` (or your preferred name)
4. Enable/disable Google Analytics as desired
5. Click **"Create project"**

### Step 2: Register iOS App

1. In Firebase Console, click the iOS icon to add an iOS app
2. Enter iOS bundle ID: `com.amritahenna.ios` (or your bundle ID from Xcode)
3. Enter App nickname: `Amrita Henna iOS`
4. Download `GoogleService-Info.plist`
5. **Important**: Add `GoogleService-Info.plist` to your Xcode project:
   - Open Xcode
   - Drag the file into your project navigator
   - Make sure "Copy items if needed" is checked
   - Make sure your target is selected

### Step 3: Add Firebase SDK to iOS Project

#### Option A: Using Swift Package Manager (Recommended)

1. Open your project in Xcode
2. Go to **File → Add Package Dependencies**
3. Enter Firebase SDK URL: `https://github.com/firebase/firebase-ios-sdk`
4. Select version: **10.20.0** or later
5. Add these packages:
   - **FirebaseCore** (required)
   - **FirebaseFunctions** (for Cloud Functions)
   - **FirebaseStorage** (for image uploads)
   - **FirebaseFirestore** (optional, for local querying)

#### Option B: Using CocoaPods

Create `Podfile` in your project root:

```ruby
platform :ios, '15.0'
use_frameworks!

target 'Amrita-Henna-IOS' do
  pod 'Firebase/Core'
  pod 'Firebase/Functions'
  pod 'Firebase/Storage'
  pod 'Firebase/Firestore'
end
```

Then run:
```bash
pod install
```

---

## Part 2: Firebase Services Setup

### Step 4: Enable Firestore Database

1. In Firebase Console, go to **Build → Firestore Database**
2. Click **"Create database"**
3. Choose **"Start in test mode"** (we'll secure it later)
4. Select a location (choose closest to your users)
5. Click **"Enable"**

### Step 5: Enable Firebase Storage

1. In Firebase Console, go to **Build → Storage**
2. Click **"Get started"**
3. Choose **"Start in test mode"** (we'll secure it later)
4. Select same location as Firestore
5. Click **"Done"**

### Step 6: Set Storage Rules (Security)

Go to **Storage → Rules** and update:

```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // Allow anyone to read images
    match /{allPaths=**} {
      allow read: if true;
    }

    // Only allow uploads to contact-images folder
    match /contact-images/{imageId} {
      allow write: if request.resource.size < 10 * 1024 * 1024 // 10MB max
                   && request.resource.contentType.matches('image/.*');
    }
  }
}
```

### Step 7: Set Firestore Rules (Security)

Go to **Firestore → Rules** and update:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Contact forms - allow creation, only admin can read
    match /contactForms/{formId} {
      allow create: if true;
      allow read, update, delete: if false; // TODO: Add admin auth
    }
  }
}
```

---

## Part 3: Cloud Functions Setup

### Step 8: Initialize Firebase Functions

```bash
cd backend
firebase login
firebase init functions
```

Select:
- **Use an existing project**: Choose your Firebase project
- **Language**: JavaScript
- **ESLint**: Yes
- **Install dependencies**: Yes

This will create a `functions` folder (we already created it with the code).

### Step 9: Copy Function Code

The function code is already in `backend/functions/index.js`. Review it to ensure it matches your needs.

### Step 10: Install Function Dependencies

```bash
cd backend/functions
npm install
```

### Step 11: Configure SendGrid for Email

#### Get SendGrid API Key

1. Go to [SendGrid](https://sendgrid.com/) and sign up/login
2. Go to **Settings → API Keys**
3. Click **"Create API Key"**
4. Name: `Amrita Henna Firebase`
5. Choose **"Full Access"** or **"Restricted Access"** with Mail Send permission
6. Copy the API key (you won't see it again!)

#### Verify Sender Email

1. Go to **Settings → Sender Authentication**
2. Click **"Verify a Single Sender"**
3. Enter your email: `amritahenna@gmail.com` (or your business email)
4. Fill in the form and submit
5. Check your email and click the verification link

#### Set Firebase Environment Config

```bash
# Set SendGrid API key
firebase functions:config:set sendgrid.apikey="YOUR_SENDGRID_API_KEY"

# Set sender email (must be verified in SendGrid)
firebase functions:config:set email.sender="amritahenna@gmail.com"

# Set recipient email (where form submissions are sent)
firebase functions:config:set email.recipient="amritahenna@gmail.com"
```

Verify configuration:
```bash
firebase functions:config:get
```

### Step 12: Deploy Cloud Functions

```bash
cd backend/functions
firebase deploy --only functions
```

This will deploy three functions:
- `submitContactForm` - Main contact form handler
- `uploadContactImage` - Image upload handler
- `getContactSubmissions` - Admin function to view submissions

After deployment, you'll see URLs like:
```
https://us-central1-YOUR-PROJECT-ID.cloudfunctions.net/submitContactForm
```

---

## Part 4: Test Your Setup

### Option A: Test in iOS Simulator

1. Open your project in Xcode
2. Build and run on simulator
3. Navigate to Contact page
4. Fill out the form and submit
5. Check your email for the notification

### Option B: Test Functions Locally (Optional)

```bash
cd backend/functions
firebase emulators:start
```

Update iOS code temporarily to use emulator:
```swift
// In ContactFormService.swift or Amrita_Henna_IOSApp.swift
Functions.functions().useEmulator(withHost: "127.0.0.1", port: 5001)
```

---

## Part 5: Monitoring and Debugging

### View Logs

```bash
firebase functions:log
```

### View Contact Submissions

1. Go to Firebase Console
2. Navigate to **Firestore Database**
3. Open `contactForms` collection
4. You'll see all submissions with details

### View Uploaded Images

1. Go to Firebase Console
2. Navigate to **Storage**
3. Open `contact-images` folder
4. You'll see all uploaded images

---

## Troubleshooting

### "Firebase not configured" error

- Make sure `GoogleService-Info.plist` is in your Xcode project
- Check that Firebase SDK packages are added
- Verify `FirebaseApp.configure()` is called in app initialization

### "Failed to upload image" error

- Check Storage rules allow writes to `contact-images/`
- Verify image size is under 10MB
- Check internet connection

### "Firebase Function error" message

- Check function logs: `firebase functions:log`
- Verify SendGrid is configured: `firebase functions:config:get`
- Ensure sender email is verified in SendGrid
- Check that functions are deployed: `firebase deploy --only functions`

### Emails not being received

- Check SendGrid sender verification
- Check spam/junk folder
- Verify recipient email in Firebase config
- Check SendGrid dashboard for delivery status

### CORS errors

Firebase Functions automatically handle CORS for iOS apps. If you still get errors:
- Verify your iOS app's bundle ID matches Firebase project
- Redeploy functions after any Firebase config changes

---

## Production Checklist

Before going live:

- [ ] Update Firestore rules to add admin authentication
- [ ] Update Storage rules to add appropriate restrictions
- [ ] Set up Firebase Security Rules for production
- [ ] Monitor Firebase usage (Storage, Functions invocations)
- [ ] Set up Firebase alerts for errors
- [ ] Consider upgrading Firebase plan if needed (check quotas)
- [ ] Review SendGrid sending limits (free tier: 100 emails/day)
- [ ] Add rate limiting to prevent abuse
- [ ] Set up Firebase App Check for additional security
- [ ] Configure custom domain for Cloud Functions (optional)

---

## Cost Considerations

### Firebase Free Tier (Spark Plan)

- **Firestore**: 1GB storage, 50K reads/day, 20K writes/day
- **Storage**: 5GB storage, 1GB/day download
- **Functions**: 2M invocations/month, 400K GB-seconds

This should be plenty for a small business app!

### SendGrid Free Tier

- **100 emails per day**
- Sufficient for contact forms

If you exceed limits, consider:
- Firebase Blaze Plan (pay as you go)
- SendGrid Essentials ($19.95/month for 50K emails)

---

## Alternative: Firebase Extensions

Instead of custom Cloud Functions, you can use Firebase Extensions:

1. Go to Firebase Console → **Extensions**
2. Install **"Trigger Email from Firestore"** extension
3. Configure with SendGrid or other email providers
4. Simpler setup, but less customizable

---

## Need Help?

- [Firebase Documentation](https://firebase.google.com/docs)
- [Firebase Functions Guide](https://firebase.google.com/docs/functions)
- [SendGrid Documentation](https://docs.sendgrid.com/)
- [Firebase Support](https://firebase.google.com/support)

---

## Summary

Your contact form now:
1. ✅ Uploads images to Firebase Storage
2. ✅ Calls Firebase Cloud Function
3. ✅ Stores submission in Firestore
4. ✅ Sends email via SendGrid
5. ✅ Returns confirmation to user

All without managing your own backend server!
