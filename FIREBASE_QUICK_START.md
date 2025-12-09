# Firebase Contact Form - Quick Start

A simplified guide to get Firebase email functionality working in 15 minutes.

## What You'll Need

- [ ] Firebase/Google account
- [ ] SendGrid account (free tier is fine)
- [ ] Xcode open with your project
- [ ] Terminal access

---

## 5-Minute Firebase Setup

### 1. Create Firebase Project (2 min)

```bash
# Visit https://console.firebase.google.com/
# Click "Add project" → Enter name → Create
```

### 2. Add iOS App (2 min)

1. Click iOS icon in Firebase Console
2. Enter bundle ID: `com.amritahenna.ios` (check Xcode)
3. Download `GoogleService-Info.plist`
4. Drag file into Xcode project (check "Copy items")

### 3. Enable Services (1 min)

In Firebase Console:
- **Firestore**: Build → Firestore Database → Create → Test mode
- **Storage**: Build → Storage → Get started → Test mode

---

## 5-Minute iOS Setup

### 1. Add Firebase SDK to Xcode (3 min)

1. File → Add Package Dependencies
2. Enter: `https://github.com/firebase/firebase-ios-sdk`
3. Add packages: **FirebaseCore**, **FirebaseFunctions**, **FirebaseStorage**

### 2. Verify Code Changes (2 min)

The code has already been updated! Just verify these files exist:
- ✅ `Amrita_Henna_IOSApp.swift` - Firebase initialized
- ✅ `ContactFormService.swift` - Using Firebase Functions
- ✅ `APIConfig.swift` - Firebase configuration notes

---

## 5-Minute Cloud Functions Setup

### 1. Install Firebase CLI & Login (1 min)

```bash
npm install -g firebase-tools
firebase login
```

### 2. Initialize & Deploy (4 min)

```bash
cd backend

# Link to your Firebase project
firebase use --add
# Select your project, give it an alias like "default"

# Install dependencies
cd functions
npm install
cd ..

# Configure SendGrid (get API key from sendgrid.com)
firebase functions:config:set sendgrid.apikey="YOUR_SENDGRID_API_KEY_HERE"
firebase functions:config:set email.sender="amritahenna@gmail.com"
firebase functions:config:set email.recipient="amritahenna@gmail.com"

# Deploy everything
firebase deploy
```

---

## SendGrid Setup (Optional if using email)

### 1. Get API Key (2 min)

1. Go to [sendgrid.com](https://sendgrid.com) → Sign up/Login
2. Settings → API Keys → Create API Key
3. Name: "Amrita Henna"
4. Choose "Full Access"
5. Copy the key (save it!)

### 2. Verify Sender (1 min)

1. Settings → Sender Authentication
2. Verify Single Sender
3. Enter: `amritahenna@gmail.com`
4. Check email → Click verification link

---

## Test It!

### Build & Run

1. Open Xcode
2. Build project (⌘B)
3. Run on simulator (⌘R)
4. Go to Contact page
5. Fill out form → Submit
6. Check your email!

### Troubleshooting

**Build errors?**
```bash
# Clean build folder
# Product → Clean Build Folder (⇧⌘K)
```

**"Firebase not configured"?**
- Check `GoogleService-Info.plist` is in Xcode project
- Verify Firebase packages are added

**"Function not found"?**
- Run `firebase deploy --only functions` again
- Check deployment logs for errors

**No email received?**
- Check spam folder
- Verify SendGrid sender is verified
- Check function logs: `firebase functions:log`

---

## What Happens When User Submits Form?

```
1. iOS App uploads images → Firebase Storage
2. iOS App calls Cloud Function with form data + image URLs
3. Cloud Function:
   - Saves submission to Firestore
   - Sends email via SendGrid
   - Returns success message
4. User sees confirmation
5. You receive email notification
```

---

## Next Steps

- [ ] Read full guide: `FIREBASE_SETUP.md`
- [ ] Test contact form in app
- [ ] Check Firebase Console for submissions
- [ ] Set up security rules for production
- [ ] Monitor usage and costs

---

## Costs

**Firebase Free Tier:**
- 2M function calls/month
- 5GB storage
- 50K Firestore reads/day

**SendGrid Free Tier:**
- 100 emails/day

**Perfect for a small business!** 🎉

---

## Need Help?

- Full setup guide: `FIREBASE_SETUP.md`
- Functions README: `backend/functions/README.md`
- Firebase docs: [firebase.google.com/docs](https://firebase.google.com/docs)

---

## Already Have Firebase for Images?

Since you mentioned using Firebase for images, you might already have:
- ✅ Firebase project created
- ✅ `GoogleService-Info.plist` added
- ✅ Firebase SDK installed

In that case, you can skip to the Cloud Functions setup section!

Just make sure to add **FirebaseFunctions** to your existing Firebase packages.
