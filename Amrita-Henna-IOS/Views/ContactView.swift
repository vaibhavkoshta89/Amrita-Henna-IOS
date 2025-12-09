//
//  ContactView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import SwiftUI

struct ContactView: View {
    var appData = AppData.shared
    @State private var showContactForm = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 12) {
                        Image(systemName: "bubble.left.and.bubble.right.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.blue)

                        Text("Get in Touch")
                            .font(.title)
                            .fontWeight(.bold)

                        Text("We'd love to hear from you! Contact us for bookings, questions, or consultations.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .padding(.top)

                    // Contact Form Button
                    Button(action: {
                        showContactForm = true
                    }) {
                        HStack {
                            Image(systemName: "paperplane.fill")
                                .font(.title2)
                            Text("Send Us a Message")
                                .font(.headline)
                                .fontWeight(.bold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.orange, .pink],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .shadow(color: .orange.opacity(0.3), radius: 8, x: 0, y: 4)
                    }
                    .padding(.horizontal)

                    // Contact Methods
                    VStack(spacing: 16) {
                        ContactMethodCard(
                            icon: "phone.fill",
                            title: "Phone",
                            value: appData.contactInfo.phone,
                            color: .green,
                            action: {
                                if let url = URL(string: "tel://\(appData.contactInfo.phone.replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "(", with: "").replacingOccurrences(of: ")", with: "").replacingOccurrences(of: "-", with: ""))") {
                                    UIApplication.shared.open(url)
                                }
                            }
                        )

                        ContactMethodCard(
                            icon: "envelope.fill",
                            title: "Email",
                            value: appData.contactInfo.email,
                            color: .blue,
                            action: {
                                if let url = URL(string: "mailto:\(appData.contactInfo.email)") {
                                    UIApplication.shared.open(url)
                                }
                            }
                        )

                        ContactMethodCard(
                            icon: "mappin.circle.fill",
                            title: "Location",
                            value: appData.contactInfo.location,
                            color: .red,
                            action: {
                                if let url = URL(string: "maps://?q=Orlando,FL") {
                                    UIApplication.shared.open(url)
                                }
                            }
                        )
                    }
                    .padding(.horizontal)

                    // Business Hours
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Business Hours")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.horizontal)

                        VStack(spacing: 12) {
                            BusinessHourRow(day: "Monday - Friday", hours: "By Appointment")
                            BusinessHourRow(day: "Saturday", hours: "By Appointment")
                            BusinessHourRow(day: "Sunday", hours: "By Appointment")
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.gray.opacity(0.1))
                        )
                        .padding(.horizontal)
                    }

                    // Social Media
                    VStack(spacing: 16) {
                        Text("Follow Us")
                            .font(.title2)
                            .fontWeight(.bold)

                        HStack(spacing: 20) {
                            SocialIconButton(
                                icon: "camera.fill",
                                color: .purple,
                                url: "https://instagram.com/amritahenna"
                            )

                            SocialIconButton(
                                icon: "play.rectangle.fill",
                                color: .red,
                                url: "https://youtube.com/@amritahenna"
                            )

                            SocialIconButton(
                                icon: "f.circle.fill",
                                color: .blue,
                                url: "https://facebook.com/amritahenna"
                            )
                        }
                    }
                    .padding(.vertical)

                    // Note
                    VStack(spacing: 8) {
                        Image(systemName: "info.circle.fill")
                            .font(.title2)
                            .foregroundColor(.orange)

                        Text("All services require prior consultation for pricing and scheduling. Please contact us to discuss your needs and book your appointment.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.orange.opacity(0.1))
                    )
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("Contact")
            .sheet(isPresented: $showContactForm) {
                ContactFormView()
            }
        }
    }
}

struct ContactMethodCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.title)
                    .foregroundColor(color)
                    .frame(width: 50)

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(value)
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundColor(.primary)
                }

                Spacer()

                Image(systemName: "arrow.right.circle.fill")
                    .foregroundColor(color)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(color.opacity(0.1))
            )
        }
    }
}

struct BusinessHourRow: View {
    let day: String
    let hours: String

    var body: some View {
        HStack {
            Text(day)
                .font(.body)
            Spacer()
            Text(hours)
                .font(.body)
                .foregroundColor(.secondary)
        }
    }
}

struct SocialIconButton: View {
    let icon: String
    let color: Color
    let url: String

    var body: some View {
        Button(action: {
            if let url = URL(string: url) {
                UIApplication.shared.open(url)
            }
        }) {
            Circle()
                .fill(color)
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(.white)
                )
        }
    }
}

#Preview {
    ContactView()
}
