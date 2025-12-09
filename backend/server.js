const express = require('express');
const cors = require('cors');
const multer = require('multer');
const sgMail = require('@sendgrid/mail');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// Configure SendGrid
sgMail.setApiKey(process.env.SENDGRID_API_KEY);

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Configure Multer for image uploads (store in memory)
const storage = multer.memoryStorage();
const upload = multer({
  storage: storage,
  limits: {
    fileSize: 10 * 1024 * 1024, // 10MB per file
    files: 10 // Max 10 files
  },
  fileFilter: (req, file, cb) => {
    // Accept images only
    if (file.mimetype.startsWith('image/')) {
      cb(null, true);
    } else {
      cb(new Error('Only image files are allowed!'), false);
    }
  }
});

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({ status: 'ok', message: 'Amrita Henna API is running' });
});

// Contact form submission endpoint
app.post('/api/contact', upload.array('images', 10), async (req, res) => {
  try {
    const { firstName, lastName, email, phone, inquiryType, message } = req.body;

    // Validate required fields
    if (!firstName || !lastName || !email || !phone || !message) {
      return res.status(400).json({
        error: 'Missing required fields',
        required: ['firstName', 'lastName', 'email', 'phone', 'message']
      });
    }

    // Prepare attachments from uploaded images
    const attachments = req.files ? req.files.map((file, index) => ({
      content: file.buffer.toString('base64'),
      filename: file.originalname || `image-${index + 1}.jpg`,
      type: file.mimetype,
      disposition: 'attachment'
    })) : [];

    // Prepare email content
    const emailContent = {
      to: process.env.RECIPIENT_EMAIL || 'amritahenna@gmail.com',
      from: process.env.SENDER_EMAIL, // Must be verified in SendGrid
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

Number of images attached: ${attachments.length}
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

          ${attachments.length > 0 ? `
          <div style="background-color: #fff3e0; padding: 15px; border-radius: 8px; margin: 20px 0;">
            <p><strong>📸 Images attached:</strong> ${attachments.length} file(s)</p>
          </div>
          ` : ''}

          <hr style="margin: 30px 0; border: none; border-top: 1px solid #ddd;">
          <p style="color: #999; font-size: 12px;">
            This email was sent from the Amrita Henna iOS app contact form.
          </p>
        </div>
      `,
      attachments: attachments
    };

    // Send email via SendGrid
    await sgMail.send(emailContent);

    console.log(`✅ Contact form submitted: ${firstName} ${lastName} (${email})`);
    console.log(`   Images attached: ${attachments.length}`);

    res.status(200).json({
      success: true,
      message: 'Thank you! We will get back to you as soon as possible.',
      submittedAt: new Date().toISOString()
    });

  } catch (error) {
    console.error('❌ Error sending email:', error);

    // Handle SendGrid specific errors
    if (error.response) {
      console.error('SendGrid error:', error.response.body);
      return res.status(500).json({
        error: 'Failed to send email',
        details: error.response.body.errors
      });
    }

    res.status(500).json({
      error: 'Failed to process contact form',
      message: error.message
    });
  }
});

// ==========================================
// APPOINTMENT MANAGEMENT ENDPOINTS
// ==========================================

// In-memory storage for appointments (replace with database in production)
// For production, use Firebase, MongoDB, or PostgreSQL
const appointments = new Map();

// Lookup appointments by email or phone
app.get('/api/appointments/lookup', (req, res) => {
  try {
    const { email, phone } = req.query;

    if (!email && !phone) {
      return res.status(400).json({
        error: 'Missing parameter',
        message: 'Please provide email or phone number'
      });
    }

    const results = Array.from(appointments.values()).filter(apt => {
      if (email) {
        return apt.email.toLowerCase() === email.toLowerCase();
      }
      if (phone) {
        // Normalize phone numbers for comparison
        const normalizedPhone = phone.replace(/\D/g, '');
        const aptPhone = apt.phone.replace(/\D/g, '');
        return aptPhone === normalizedPhone;
      }
      return false;
    });

    res.json({
      success: true,
      appointments: results
    });

  } catch (error) {
    console.error('Error looking up appointments:', error);
    res.status(500).json({
      error: 'Failed to lookup appointments',
      message: error.message
    });
  }
});

// Get appointment by ID (booking code)
app.get('/api/appointments/:id', (req, res) => {
  try {
    const { id } = req.params;
    const appointment = appointments.get(id.toUpperCase());

    if (!appointment) {
      return res.status(404).json({
        error: 'Appointment not found',
        message: 'No appointment found with this booking code'
      });
    }

    res.json(appointment);

  } catch (error) {
    console.error('Error getting appointment:', error);
    res.status(500).json({
      error: 'Failed to get appointment',
      message: error.message
    });
  }
});

// Create new appointment (ADMIN only - protect this in production!)
app.post('/api/appointments', express.json(), (req, res) => {
  try {
    const {
      customerName,
      email,
      phone,
      serviceType,
      appointmentDate,
      appointmentTime,
      location,
      notes,
      status,
      totalPrice,
      depositPaid,
      designPreferences,
      estimatedDuration
    } = req.body;

    // Validate required fields
    if (!customerName || !email || !phone || !serviceType || !appointmentDate || !appointmentTime || !location) {
      return res.status(400).json({
        error: 'Missing required fields',
        required: ['customerName', 'email', 'phone', 'serviceType', 'appointmentDate', 'appointmentTime', 'location']
      });
    }

    // Generate unique ID (in production, use UUID or database auto-increment)
    const id = generateBookingCode();

    const appointment = {
      id,
      customerName,
      email,
      phone,
      serviceType,
      appointmentDate,
      appointmentTime,
      location,
      notes: notes || null,
      status: status || 'Pending',
      totalPrice: totalPrice || null,
      depositPaid: depositPaid || false,
      designPreferences: designPreferences || null,
      estimatedDuration: estimatedDuration || null,
      createdAt: new Date().toISOString(),
      updatedAt: new Date().toISOString()
    };

    appointments.set(id, appointment);

    console.log(`✅ Appointment created: ${id} for ${customerName} (${email})`);

    res.status(201).json({
      success: true,
      message: 'Appointment created successfully',
      appointment
    });

  } catch (error) {
    console.error('Error creating appointment:', error);
    res.status(500).json({
      error: 'Failed to create appointment',
      message: error.message
    });
  }
});

// Update appointment (ADMIN only - protect this in production!)
app.put('/api/appointments/:id', express.json(), (req, res) => {
  try {
    const { id } = req.params;
    const appointment = appointments.get(id.toUpperCase());

    if (!appointment) {
      return res.status(404).json({
        error: 'Appointment not found'
      });
    }

    // Update fields
    const updates = req.body;
    const updatedAppointment = {
      ...appointment,
      ...updates,
      id: appointment.id, // Don't allow ID changes
      createdAt: appointment.createdAt, // Don't allow createdAt changes
      updatedAt: new Date().toISOString()
    };

    appointments.set(id.toUpperCase(), updatedAppointment);

    console.log(`✅ Appointment updated: ${id}`);

    res.json({
      success: true,
      message: 'Appointment updated successfully',
      appointment: updatedAppointment
    });

  } catch (error) {
    console.error('Error updating appointment:', error);
    res.status(500).json({
      error: 'Failed to update appointment',
      message: error.message
    });
  }
});

// Delete appointment (ADMIN only - protect this in production!)
app.delete('/api/appointments/:id', (req, res) => {
  try {
    const { id } = req.params;
    const deleted = appointments.delete(id.toUpperCase());

    if (!deleted) {
      return res.status(404).json({
        error: 'Appointment not found'
      });
    }

    console.log(`✅ Appointment deleted: ${id}`);

    res.json({
      success: true,
      message: 'Appointment deleted successfully'
    });

  } catch (error) {
    console.error('Error deleting appointment:', error);
    res.status(500).json({
      error: 'Failed to delete appointment',
      message: error.message
    });
  }
});

// List all appointments (ADMIN only - protect this in production!)
app.get('/api/appointments', (req, res) => {
  try {
    const allAppointments = Array.from(appointments.values());

    res.json({
      success: true,
      count: allAppointments.length,
      appointments: allAppointments
    });

  } catch (error) {
    console.error('Error listing appointments:', error);
    res.status(500).json({
      error: 'Failed to list appointments',
      message: error.message
    });
  }
});

// Helper function to generate booking codes
function generateBookingCode() {
  const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; // Avoid confusing characters
  let code = '';
  for (let i = 0; i < 6; i++) {
    code += chars.charAt(Math.floor(Math.random() * chars.length));
  }
  // Check if code already exists
  if (appointments.has(code)) {
    return generateBookingCode(); // Recursive call if collision
  }
  return code;
}

// Error handling middleware
app.use((error, req, res, next) => {
  if (error instanceof multer.MulterError) {
    if (error.code === 'LIMIT_FILE_SIZE') {
      return res.status(400).json({
        error: 'File too large',
        message: 'Maximum file size is 10MB per image'
      });
    }
    if (error.code === 'LIMIT_FILE_COUNT') {
      return res.status(400).json({
        error: 'Too many files',
        message: 'Maximum 10 images allowed'
      });
    }
  }

  res.status(500).json({
    error: 'Server error',
    message: error.message
  });
});

// Start server
app.listen(PORT, () => {
  console.log(`
🚀 Amrita Henna Backend Server Started
=====================================
Port: ${PORT}
SendGrid: ${process.env.SENDGRID_API_KEY ? '✅ Configured' : '❌ Not configured'}
Recipient: ${process.env.RECIPIENT_EMAIL || 'amritahenna@gmail.com'}
Sender: ${process.env.SENDER_EMAIL || '❌ Not configured'}
  `);
});
