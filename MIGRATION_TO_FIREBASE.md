# Migration Guide: Node.js Backend → Firebase

This guide explains what changed when migrating from the Node.js/SendGrid backend to Firebase.

## What Changed?

### Before (Node.js Backend)
```
iOS App → Node.js Server → SendGrid → Email
          ↓
        Multer (image handling)
```

### After (Firebase)
```
iOS App → Firebase Storage (images)
       → Firebase Functions → SendGrid → Email
       → Firestore (form data storage)
```

## Key Benefits

✅ **No server management** - Firebase handles scaling automatically
✅ **Better image handling** - Direct uploads to Firebase Storage
✅ **Data persistence** - Form submissions stored in Firestore
✅ **Better security** - Firebase security rules
✅ **Offline support** - Firebase SDK handles connectivity
✅ **Real-time monitoring** - Firebase Console dashboard
✅ **Cost effective** - Generous free tier

## Files Changed

### Modified Files

1. **`ContactFormService.swift`**
   - Changed from REST API to Firebase SDK
   - Added Firebase Storage for images
   - Added Firebase Functions for form submission

2. **`Amrita_Henna_IOSApp.swift`**
   - Added Firebase initialization

3. **`APIConfig.swift`**
   - Updated comments to reflect Firebase usage
   - Kept legacy backend config for appointments

### New Files Created

1. **`backend/functions/`** - Firebase Cloud Functions
   - `index.js` - Main functions code
   - `package.json` - Dependencies
   - `README.md` - Functions documentation

2. **`backend/firebase.json`** - Firebase project config

3. **`backend/firestore.rules`** - Database security rules

4. **`backend/storage.rules`** - Storage security rules

5. **`FIREBASE_SETUP.md`** - Complete setup guide

6. **`FIREBASE_QUICK_START.md`** - Quick setup guide

## Code Comparison

### Before: Multipart Form Upload
```swift
// Old ContactFormService.swift
func submitContactForm(data: ContactFormData) async throws -> String {
    // Create multipart form data
    var body = Data()
    body.append(formField(named: "firstName", value: data.firstName, ...))
    // ... more form fields
    // Add image data to body
    // Send to Node.js server
    let (responseData, _) = try await URLSession.shared.data(for: request)
}
```

### After: Firebase Functions
```swift
// New ContactFormService.swift
func submitContactForm(data: ContactFormData) async throws -> String {
    // Upload images to Firebase Storage
    var imageUrls: [String] = []
    for image in data.images {
        let imageUrl = try await uploadImage(image, ...)
        imageUrls.append(imageUrl)
    }

    // Call Firebase Function
    let result = try await functions
        .httpsCallable("submitContactForm")
        .call(formData)
}
```

## What About the Old Backend?

### Keep It For Now

The old Node.js backend (`backend/server.js`) is still useful for:
- **Appointments management** endpoints (still in use)
- **Local testing** without Firebase
- **Backup/fallback** option

### When to Remove It

You can remove the old backend when:
- You migrate appointments to Firebase (if desired)
- All features are using Firebase
- You're confident in the Firebase setup

## Breaking Changes

### None for Users!

The contact form UI (`ContactFormView.swift`) didn't change at all. Users won't notice any difference.

### For Developers

If you were using `ContactFormService` in other places:
- Same public API: `submitContactForm(data:)`
- Same return type: `async throws -> String`
- Same `ContactFormData` struct

**No code changes needed** in other parts of your app!

## Dependencies Added

### Swift Packages (iOS)
```
FirebaseCore
FirebaseFunctions
FirebaseStorage
```

### npm Packages (Functions)
```
firebase-admin
firebase-functions
@sendgrid/mail
busboy
```

## Security Improvements

### Before
- Basic Express.js server
- No rate limiting
- No data persistence
- No authentication

### After
- Firebase security rules
- Built-in DDoS protection
- Firestore for auditing
- Ready for Firebase Auth integration

## Monitoring Improvements

### Before
```bash
# Check logs
heroku logs --tail  # If deployed to Heroku
# or
node server.js      # Local logs
```

### After
```bash
# Rich logging and monitoring
firebase functions:log
# Plus Firebase Console dashboard with:
# - Request counts
# - Error rates
# - Performance metrics
# - Cost tracking
```

## Cost Comparison

### Before (Heroku Example)
- **Free tier**: Sleep after 30 min inactivity
- **Hobby**: $7/month for always-on
- **SendGrid**: Still needed ($0 for free tier)

### After (Firebase)
- **Free tier**: No sleep, 2M invocations/month
- **Pay-as-you-go**: Only pay for usage above free tier
- **SendGrid**: Still needed ($0 for free tier)

**Most small businesses stay in free tier!**

## Rollback Plan

If you need to rollback to the old backend:

1. **Revert iOS code:**
   ```bash
   git checkout ContactFormService.swift
   git checkout Amrita_Henna_IOSApp.swift
   ```

2. **Start old server:**
   ```bash
   cd backend
   npm install
   node server.js
   ```

3. **Update API config:**
   - Set correct `baseURL` in `APIConfig.swift`

## Testing Checklist

Before fully migrating:

- [ ] Test contact form submission with no images
- [ ] Test with 1 image
- [ ] Test with 10 images (max)
- [ ] Test with large images (near 10MB)
- [ ] Verify email received
- [ ] Check Firestore for submission record
- [ ] Check Storage for uploaded images
- [ ] Test error handling (bad email, etc.)
- [ ] Test on real device (not just simulator)

## Production Migration Steps

1. **Setup Firebase** (while old backend still running)
   - Follow `FIREBASE_QUICK_START.md`
   - Test thoroughly

2. **Deploy new iOS app version**
   - Submit to App Store with Firebase code
   - Wait for approval

3. **Monitor both systems**
   - Old backend for existing app users
   - Firebase for new app version users

4. **After all users update**
   - Can deprecate old backend
   - Save costs by shutting down Heroku/VPS

## FAQs

**Q: Do I need to keep the Node.js backend?**
A: Only if you're using it for appointments. The contact form is now fully Firebase.

**Q: Can I use both?**
A: Yes! You can keep Node.js for appointments and use Firebase for contact forms.

**Q: What about existing form submissions?**
A: Old submissions (if you stored them) stay in your old system. New ones go to Firestore.

**Q: Will this work offline?**
A: Firebase SDK handles offline scenarios gracefully. It will queue requests and retry.

**Q: Can I add more features?**
A: Yes! Firebase Functions can be extended easily. Just add new functions to `index.js`.

---

## Need Help?

- **Setup issues**: See `FIREBASE_QUICK_START.md`
- **Detailed guide**: See `FIREBASE_SETUP.md`
- **Functions help**: See `backend/functions/README.md`
- **Firebase docs**: https://firebase.google.com/docs

---

## Summary

✅ **iOS app** updated to use Firebase SDK
✅ **Images** now upload to Firebase Storage
✅ **Forms** processed by Firebase Functions
✅ **Data** stored in Firestore
✅ **Emails** still sent via SendGrid
✅ **Old backend** can remain for other features
✅ **No breaking changes** for users

**Result: More reliable, scalable, and easier to maintain!** 🎉
