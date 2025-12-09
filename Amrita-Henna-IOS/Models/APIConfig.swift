//
//  APIConfig.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import Foundation

struct APIConfig {
    // MARK: - Firebase Configuration
    // Firebase is now used for:
    // - Contact form submissions (via Cloud Functions)
    // - Image uploads (via Firebase Storage)
    // - Email notifications (via Cloud Functions + SendGrid)
    //
    // Configuration is handled via GoogleService-Info.plist
    // See FIREBASE_SETUP.md for detailed setup instructions

    // MARK: - Legacy Backend Configuration (Optional)
    // If you still want to use the Node.js backend for appointments or other features

    // Change this to your deployed backend URL
    // For local testing: "http://localhost:3000"
    // For production: "https://your-app.herokuapp.com" or your deployed URL
    static let baseURL = "http://localhost:3000"

    // API Endpoints (for non-Firebase features)
    static let appointmentsEndpoint = "\(baseURL)/api/appointments"
    static let healthEndpoint = "\(baseURL)/health"

    // MARK: - Helper Methods

    static func isLegacyBackendConfigured() -> Bool {
        return !baseURL.isEmpty && baseURL != "YOUR_BACKEND_URL_HERE"
    }
}
