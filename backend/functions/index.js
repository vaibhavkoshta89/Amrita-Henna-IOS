const functions = require('firebase-functions');
const admin = require('firebase-admin');
const sgMail = require('@sendgrid/mail');
const Busboy = require('busboy');

// Initialize Firebase Admin
admin.initializeApp();

// Configure SendGrid (you can also use Firebase Extensions for this)
// Get API key from Firebase environment config
const SENDGRID_API_KEY = functions.config().sendgrid?.apikey;
if (SENDGRID_API_KEY) {
  sgMail.setApiKey(SENDGRID_API_KEY);
}

/**
 * Contact Form Submission Handler
 *
 * This function handles contact form submissions with image uploads.
 * Images are uploaded to Firebase Storage and email is sent via SendGrid.
 *
 * Call this function from your iOS app using Firebase Functions SDK.
 */
exports.submitContactForm = functions.https.onCall(async (data, context) => {
  try {
    // Validate required fields
    const { firstName, lastName, email, phone, inquiryType, message, imageUrls } = data;

    if (!firstName || !lastName || !email || !phone || !message) {
      throw new functions.https.HttpsError(
        'invalid-argument',
        'Missing required fields: firstName, lastName, email, phone, and message are required.'
      );
    }

    // Validate email format
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
      throw new functions.https.HttpsError(
        'invalid-argument',
        'Invalid email address format.'
      );
    }

    // Get configuration from environment
    const recipientEmail = functions.config().email?.recipient || 'amritahenna@gmail.com';
    const senderEmail = functions.config().email?.sender;

    if (!senderEmail) {
      throw new functions.https.HttpsError(
        'failed-precondition',
        'Email sender not configured. Please set up Firebase environment config.'
      );
    }

    // Store contact form submission in Firestore
    const submissionRef = await admin.firestore().collection('contactForms').add({
      firstName,
      lastName,
      email,
      phone,
      inquiryType: inquiryType || 'General Inquiry',
      message,
      imageUrls: imageUrls || [],
      submittedAt: admin.firestore.FieldValue.serverTimestamp(),
      status: 'pending'
    });

    // Prepare email attachments (if images were uploaded to Storage)
    const attachments = [];
    if (imageUrls && imageUrls.length > 0) {
      // Images are already in Firebase Storage, we'll include links in the email
      // For actual attachments, you'd need to download and encode them
    }

    // Prepare email content
    const emailContent = {
      to: recipientEmail,
      from: senderEmail,
      replyTo: email,
      subject: `Contact Form: ${inquiryType || 'General Inquiry'}`,
      text: `
New Contact Form Submission
===========================

Name: ${firstName} ${lastName}
Email: ${email}
Phone: ${phone}
Inquiry Type: ${inquiryType || 'Not specified'}

Message:
${message}

${imageUrls && imageUrls.length > 0 ? `\nImages attached: ${imageUrls.length}\nView images in Firebase Console or at the URLs below:\n${imageUrls.join('\n')}` : ''}

Submission ID: ${submissionRef.id}
      `,
      html: `
        <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
          <h2 style="color: #ff6b35;">New Contact Form Submission</h2>

          <div style="background-color: #f5f5f5; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <p><strong>Name:</strong> ${firstName} ${lastName}</p>
            <p><strong>Email:</strong> <a href="mailto:${email}">${email}</a></p>
            <p><strong>Phone:</strong> <a href="tel:${phone}">${phone}</a></p>
            <p><strong>Inquiry Type:</strong> ${inquiryType || 'Not specified'}</p>
          </div>

          <div style="margin: 20px 0;">
            <h3 style="color: #333;">Message:</h3>
            <p style="white-space: pre-wrap;">${message}</p>
          </div>

          ${imageUrls && imageUrls.length > 0 ? `
          <div style="background-color: #fff3e0; padding: 15px; border-radius: 8px; margin: 20px 0;">
            <p><strong>📸 Images uploaded:</strong> ${imageUrls.length} file(s)</p>
            <div style="margin-top: 10px;">
              ${imageUrls.map((url, index) => `
                <div style="margin-bottom: 10px;">
                  <a href="${url}" style="color: #ff6b35;">View Image ${index + 1}</a>
                </div>
              `).join('')}
            </div>
          </div>
          ` : ''}

          <hr style="margin: 30px 0; border: none; border-top: 1px solid #ddd;">
          <p style="color: #999; font-size: 12px;">
            This email was sent from the Amrita Henna iOS app.<br>
            Submission ID: ${submissionRef.id}
          </p>
        </div>
      `
    };

    // Send email via SendGrid
    if (SENDGRID_API_KEY) {
      await sgMail.send(emailContent);
      console.log(`✅ Email sent for submission: ${submissionRef.id}`);
    } else {
      console.warn('⚠️ SendGrid not configured. Email not sent.');
      // You could use Firebase Extensions or another email service here
    }

    // Update submission status
    await submissionRef.update({
      status: 'sent',
      emailSentAt: admin.firestore.FieldValue.serverTimestamp()
    });

    return {
      success: true,
      message: 'Thank you! We will get back to you as soon as possible.',
      submissionId: submissionRef.id,
      submittedAt: new Date().toISOString()
    };

  } catch (error) {
    console.error('❌ Error processing contact form:', error);

    // Handle SendGrid errors
    if (error.response) {
      console.error('SendGrid error:', error.response.body);
    }

    // Throw appropriate error
    if (error instanceof functions.https.HttpsError) {
      throw error;
    }

    throw new functions.https.HttpsError(
      'internal',
      `Failed to process contact form: ${error.message}`
    );
  }
});

/**
 * Upload Image to Firebase Storage
 *
 * This function handles image uploads for the contact form.
 * Call this before submitting the contact form to get image URLs.
 */
exports.uploadContactImage = functions.https.onCall(async (data, context) => {
  try {
    const { imageData, fileName } = data;

    if (!imageData) {
      throw new functions.https.HttpsError(
        'invalid-argument',
        'Image data is required'
      );
    }

    // Decode base64 image
    const buffer = Buffer.from(imageData, 'base64');

    // Create unique filename
    const timestamp = Date.now();
    const sanitizedFileName = fileName?.replace(/[^a-zA-Z0-9.-]/g, '_') || 'image.jpg';
    const storagePath = `contact-images/${timestamp}-${sanitizedFileName}`;

    // Upload to Firebase Storage
    const bucket = admin.storage().bucket();
    const file = bucket.file(storagePath);

    await file.save(buffer, {
      metadata: {
        contentType: 'image/jpeg',
        metadata: {
          uploadedAt: new Date().toISOString()
        }
      }
    });

    // Make file publicly accessible (optional - you can use signed URLs instead)
    await file.makePublic();

    // Get public URL
    const publicUrl = `https://storage.googleapis.com/${bucket.name}/${storagePath}`;

    console.log(`✅ Image uploaded: ${storagePath}`);

    return {
      success: true,
      imageUrl: publicUrl,
      storagePath: storagePath
    };

  } catch (error) {
    console.error('❌ Error uploading image:', error);

    throw new functions.https.HttpsError(
      'internal',
      `Failed to upload image: ${error.message}`
    );
  }
});

/**
 * Get Contact Form Submissions (Admin only)
 *
 * Retrieve all contact form submissions from Firestore
 */
exports.getContactSubmissions = functions.https.onCall(async (data, context) => {
  try {
    // TODO: Add authentication check for admin users
    // if (!context.auth) {
    //   throw new functions.https.HttpsError('unauthenticated', 'Must be authenticated');
    // }

    const { limit = 50, startAfter } = data;

    let query = admin.firestore()
      .collection('contactForms')
      .orderBy('submittedAt', 'desc')
      .limit(limit);

    if (startAfter) {
      query = query.startAfter(startAfter);
    }

    const snapshot = await query.get();
    const submissions = [];

    snapshot.forEach(doc => {
      submissions.push({
        id: doc.id,
        ...doc.data()
      });
    });

    return {
      success: true,
      submissions,
      count: submissions.length
    };

  } catch (error) {
    console.error('❌ Error getting submissions:', error);

    throw new functions.https.HttpsError(
      'internal',
      `Failed to get submissions: ${error.message}`
    );
  }
});
