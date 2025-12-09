//
//  ContactFormService.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import Foundation
import UIKit
import FirebaseCore
import FirebaseFunctions
import FirebaseStorage

class ContactFormService {
    static let shared = ContactFormService()

    private let functions = Functions.functions()
    private let storage = Storage.storage()

    private init() {}

    struct ContactFormData {
        let firstName: String
        let lastName: String
        let email: String
        let phone: String
        let inquiryType: String
        let message: String
        let images: [UIImage]
    }

    struct FirebaseResponse: Codable {
        let success: Bool
        let message: String
        let submissionId: String?
        let submittedAt: String?
    }

    struct ImageUploadResponse: Codable {
        let success: Bool
        let imageUrl: String
        let storagePath: String
    }

    /// Submit contact form using Firebase Cloud Functions
    func submitContactForm(data: ContactFormData) async throws -> String {
        // Step 1: Upload images to Firebase Storage
        var imageUrls: [String] = []

        for (index, image) in data.images.enumerated() {
            do {
                let imageUrl = try await uploadImage(image, fileName: "contact-image-\(index + 1).jpg")
                imageUrls.append(imageUrl)
            } catch {
                print("Failed to upload image \(index + 1): \(error.localizedDescription)")
                // Continue with other images even if one fails
            }
        }

        // Step 2: Submit form data with image URLs to Cloud Function
        let formData: [String: Any] = [
            "firstName": data.firstName,
            "lastName": data.lastName,
            "email": data.email,
            "phone": data.phone,
            "inquiryType": data.inquiryType,
            "message": data.message,
            "imageUrls": imageUrls
        ]

        // Call Firebase Cloud Function
        do {
            let result = try await functions.httpsCallable("submitContactForm").call(formData)

            if let response = result.data as? [String: Any],
               let success = response["success"] as? Bool,
               success,
               let message = response["message"] as? String {
                return message
            } else {
                throw NSError(
                    domain: "ContactFormService",
                    code: -1,
                    userInfo: [NSLocalizedDescriptionKey: "Invalid response from server"]
                )
            }
        } catch let error as NSError {
            // Handle Firebase Functions errors
            if error.domain == FunctionsErrorDomain {
                let code = FunctionsErrorCode(rawValue: error.code)
                let message = error.localizedDescription
                let details = error.userInfo[FunctionsErrorDetailsKey]

                print("Firebase Function Error:")
                print("Code: \(code?.rawValue ?? -1)")
                print("Message: \(message)")
                print("Details: \(details ?? "none")")

                throw NSError(
                    domain: "ContactFormService",
                    code: error.code,
                    userInfo: [NSLocalizedDescriptionKey: message]
                )
            }
            throw error
        }
    }

    /// Upload a single image to Firebase Storage
    private func uploadImage(_ image: UIImage, fileName: String) async throws -> String {
        // Compress image
        guard let imageData = image.jpegData(compressionQuality: 0.7) else {
            throw NSError(
                domain: "ContactFormService",
                code: -1,
                userInfo: [NSLocalizedDescriptionKey: "Failed to compress image"]
            )
        }

        // Create storage reference
        let timestamp = Int(Date().timeIntervalSince1970)
        let storagePath = "contact-images/\(timestamp)-\(fileName)"
        let storageRef = storage.reference().child(storagePath)

        // Upload image
        let metadata = StorageMetadata()
        metadata.contentType = "image/jpeg"

        do {
            // Upload data
            _ = try await storageRef.putDataAsync(imageData, metadata: metadata)

            // Get download URL
            let downloadURL = try await storageRef.downloadURL()
            return downloadURL.absoluteString

        } catch {
            throw NSError(
                domain: "ContactFormService",
                code: -1,
                userInfo: [NSLocalizedDescriptionKey: "Failed to upload image: \(error.localizedDescription)"]
            )
        }
    }
}

// MARK: - Firebase Storage Extension for async/await
extension StorageReference {
    func putDataAsync(_ data: Data, metadata: StorageMetadata? = nil) async throws -> StorageMetadata {
        return try await withCheckedThrowingContinuation { continuation in
            self.putData(data, metadata: metadata) { metadata, error in
                if let error = error {
                    continuation.resume(throwing: error)
                } else if let metadata = metadata {
                    continuation.resume(returning: metadata)
                } else {
                    continuation.resume(throwing: NSError(
                        domain: "FirebaseStorage",
                        code: -1,
                        userInfo: [NSLocalizedDescriptionKey: "Unknown error occurred"]
                    ))
                }
            }
        }
    }
}
