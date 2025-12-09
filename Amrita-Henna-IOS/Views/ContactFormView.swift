//
//  ContactFormView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import SwiftUI
import PhotosUI

struct ContactFormView: View {
    @Environment(\.dismiss) var dismiss

    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var selectedInquiryType = "Bridal Henna Inquiry"
    @State private var message = ""
    @State private var selectedImages: [UIImage] = []
    @State private var showImagePicker = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var isSubmitting = false

    let inquiryTypes = [
        "Feedback",
        "Bridal Henna Inquiry",
        "Schedule Appointment",
        "Individual Appointment"
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 8) {
                        Image(systemName: "envelope.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.orange)

                        Text("Contact Us")
                            .font(.title)
                            .fontWeight(.bold)

                        Text("Fill out the form below and we'll get back to you soon")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top)

                    // Name Fields
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Name *")
                            .font(.headline)

                        HStack(spacing: 12) {
                            VStack(alignment: .leading, spacing: 4) {
                                TextField("First Name", text: $firstName)
                                    .textFieldStyle(CustomTextFieldStyle())
                                Text("First")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                TextField("Last Name", text: $lastName)
                                    .textFieldStyle(CustomTextFieldStyle())
                                Text("Last")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }

                    // Email
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email *")
                            .font(.headline)
                        TextField("your@email.com", text: $email)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .textFieldStyle(CustomTextFieldStyle())
                    }

                    // Phone
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Phone *")
                            .font(.headline)
                        TextField("(123) 456-7890", text: $phone)
                            .keyboardType(.phonePad)
                            .textFieldStyle(CustomTextFieldStyle())
                    }

                    // Inquiry Type
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Inquiry Type")
                            .font(.headline)

                        Menu {
                            ForEach(inquiryTypes, id: \.self) { type in
                                Button(type) {
                                    selectedInquiryType = type
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedInquiryType)
                                    .foregroundColor(.primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.secondary)
                            }
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                        }
                    }

                    // Message
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Message *")
                            .font(.headline)

                        TextEditor(text: $message)
                            .frame(height: 120)
                            .padding(8)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    // Image Upload Section
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Upload Design Pictures")
                                .font(.headline)
                            Spacer()
                            Text("\(selectedImages.count)/10")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }

                        Text("Sample design pictures can be uploaded (up to 10 images)")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        // Selected Images Grid
                        if !selectedImages.isEmpty {
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                                ForEach(0..<selectedImages.count, id: \.self) { index in
                                    ZStack(alignment: .topTrailing) {
                                        Image(uiImage: selectedImages[index])
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 100, height: 100)
                                            .clipShape(RoundedRectangle(cornerRadius: 10))

                                        Button(action: {
                                            selectedImages.remove(at: index)
                                        }) {
                                            Image(systemName: "xmark.circle.fill")
                                                .foregroundColor(.white)
                                                .background(Circle().fill(Color.red))
                                                .font(.title3)
                                        }
                                        .offset(x: 8, y: -8)
                                    }
                                }
                            }
                        }

                        // Add Images Button
                        if selectedImages.count < 10 {
                            Button(action: {
                                showImagePicker = true
                            }) {
                                HStack {
                                    Image(systemName: "photo.on.rectangle.angled")
                                        .font(.title2)
                                    Text(selectedImages.isEmpty ? "Add Images" : "Add More Images")
                                        .font(.headline)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.orange.opacity(0.1))
                                .foregroundColor(.orange)
                                .cornerRadius(10)
                            }
                        }
                    }

                    // Submit Button
                    Button(action: submitForm) {
                        HStack {
                            if isSubmitting {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            }
                            Text(isSubmitting ? "Sending..." : "SEND")
                                .font(.headline)
                                .fontWeight(.bold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(isFormValid ? Color.orange : Color.gray)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(!isFormValid || isSubmitting)

                    // Note
                    Text("* Required fields")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(selectedImages: $selectedImages, maxImages: 10)
            }
            .alert("Message", isPresented: $showAlert) {
                Button("OK") {
                    if alertMessage.contains("Thank you") || alertMessage.contains("success") {
                        dismiss()
                    }
                }
            } message: {
                Text(alertMessage)
            }
        }
    }

    var isFormValid: Bool {
        !firstName.isEmpty &&
        !lastName.isEmpty &&
        !email.isEmpty &&
        email.contains("@") &&
        !phone.isEmpty &&
        !message.isEmpty
    }

    func submitForm() {
        isSubmitting = true

        Task {
            do {
                // Create form data
                let formData = ContactFormService.ContactFormData(
                    firstName: firstName,
                    lastName: lastName,
                    email: email,
                    phone: phone,
                    inquiryType: selectedInquiryType,
                    message: message,
                    images: selectedImages
                )

                // Submit to backend API
                let responseMessage = try await ContactFormService.shared.submitContactForm(data: formData)

                // Handle success
                await MainActor.run {
                    isSubmitting = false
                    alertMessage = responseMessage
                    showAlert = true
                }

            } catch {
                // Handle error
                await MainActor.run {
                    isSubmitting = false
                    alertMessage = "Failed to send message: \(error.localizedDescription)\n\nPlease try again or contact us directly at amritahenna@gmail.com"
                    showAlert = true
                }
            }
        }
    }
}

struct CustomTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
    }
}

// Image Picker for multiple images
struct ImagePicker: UIViewControllerRepresentable {
    @Binding var selectedImages: [UIImage]
    var maxImages: Int
    @Environment(\.dismiss) var dismiss

    func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration()
        config.filter = .images
        config.selectionLimit = maxImages - selectedImages.count

        let picker = PHPickerViewController(configuration: config)
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            parent.dismiss()

            for result in results {
                if result.itemProvider.canLoadObject(ofClass: UIImage.self) {
                    result.itemProvider.loadObject(ofClass: UIImage.self) { [weak self] image, error in
                        if let image = image as? UIImage {
                            DispatchQueue.main.async {
                                if let self = self,
                                   self.parent.selectedImages.count < self.parent.maxImages {
                                    self.parent.selectedImages.append(image)
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ContactFormView()
}
