# Firebase Cloud Functions for Amrita Henna

This directory contains Firebase Cloud Functions for the Amrita Henna iOS app.

## Functions

### 1. submitContactForm

Handles contact form submissions with email notifications.

**Input:**
```json
{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john@example.com",
  "phone": "+1234567890",
  "inquiryType": "Bridal Henna Inquiry",
  "message": "I would like to book...",
  "imageUrls": ["https://storage.googleapis.com/..."]
}
```

**Output:**
```json
{
  "success": true,
  "message": "Thank you! We will get back to you as soon as possible.",
  "submissionId": "abc123",
  "submittedAt": "2024-01-15T10:30:00Z"
}
```

### 2. uploadContactImage

Uploads an image to Firebase Storage for contact forms.

**Input:**
```json
{
  "imageData": "base64_encoded_image_data",
  "fileName": "design-photo.jpg"
}
```

**Output:**
```json
{
  "success": true,
  "imageUrl": "https://storage.googleapis.com/...",
  "storagePath": "contact-images/123456789-design-photo.jpg"
}
```

### 3. getContactSubmissions (Admin)

Retrieves contact form submissions from Firestore.

**Input:**
```json
{
  "limit": 50,
  "startAfter": "optional_document_id"
}
```

**Output:**
```json
{
  "success": true,
  "submissions": [...],
  "count": 25
}
```

## Setup

1. Install dependencies:
```bash
npm install
```

2. Configure environment variables:
```bash
# SendGrid API key
firebase functions:config:set sendgrid.apikey="YOUR_API_KEY"

# Email addresses
firebase functions:config:set email.sender="amritahenna@gmail.com"
firebase functions:config:set email.recipient="amritahenna@gmail.com"
```

3. Deploy functions:
```bash
firebase deploy --only functions
```

## Local Development

1. Start emulators:
```bash
firebase emulators:start
```

2. Update iOS app to use emulator:
```swift
Functions.functions().useEmulator(withHost: "127.0.0.1", port: 5001)
Storage.storage().useEmulator(withHost: "127.0.0.1", port: 9199)
```

## Monitoring

View logs:
```bash
firebase functions:log
```

View logs for specific function:
```bash
firebase functions:log --only submitContactForm
```

## Security Notes

- These are callable functions (not HTTP functions) for better security
- Add authentication for admin functions before production
- Consider adding rate limiting to prevent abuse
- Monitor Firebase usage to stay within quotas

## Cost Optimization

- Images are uploaded directly from iOS to Storage (not through Functions)
- Functions only process metadata and send emails
- Firestore writes are minimal (one per submission)
- Consider caching or batching if you get high volume

## Alternatives to SendGrid

You can replace SendGrid with:

1. **Nodemailer with Gmail**: Free, but limited to 500 emails/day
2. **Firebase Extensions**: Pre-built email extensions
3. **Mailgun**: Another email service provider
4. **AWS SES**: Cost-effective for high volume

To switch, modify the email sending section in `index.js`.
