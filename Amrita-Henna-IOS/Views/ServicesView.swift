//
//  ServicesView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import SwiftUI

struct ServicesView: View {
    var appData = AppData.shared

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    VStack(spacing: 8) {
                        Text("Professional Henna Services")
                            .font(.title2)
                            .fontWeight(.bold)

                        Text("All services require consultation for exact pricing and scheduling")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .padding(.vertical)

                    // Services List
                    ForEach(appData.services) { service in
                        ServiceCard(service: service)
                    }

                    // Contact Section
                    VStack(spacing: 16) {
                        Divider()
                            .padding(.vertical)

                        Text("Ready to Book?")
                            .font(.title3)
                            .fontWeight(.bold)

                        Text("Contact us for personalized consultations and custom packages")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)

                        VStack(spacing: 12) {
                            ContactButton(
                                icon: "phone.fill",
                                title: "Call Now",
                                subtitle: appData.contactInfo.phone,
                                color: .green,
                                action: {
                                    if let url = URL(string: "tel://\(appData.contactInfo.phone.replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "(", with: "").replacingOccurrences(of: ")", with: "").replacingOccurrences(of: "-", with: ""))") {
                                        UIApplication.shared.open(url)
                                    }
                                }
                            )

                            ContactButton(
                                icon: "envelope.fill",
                                title: "Send Email",
                                subtitle: appData.contactInfo.email,
                                color: .blue,
                                action: {
                                    if let url = URL(string: "mailto:\(appData.contactInfo.email)") {
                                        UIApplication.shared.open(url)
                                    }
                                }
                            )
                        }
                    }
                    .padding()
                }
                .padding()
            }
            .navigationTitle("Services")
        }
    }
}

struct ServiceCard: View {
    let service: Service

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: service.icon)
                    .font(.system(size: 32))
                    .foregroundColor(.orange)
                    .frame(width: 50, height: 50)

                VStack(alignment: .leading, spacing: 4) {
                    Text(service.name)
                        .font(.headline)

                    Text(service.startingPrice)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.green)
                }

                Spacer()
            }

            Text(service.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.gray.opacity(0.1))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.orange.opacity(0.3), lineWidth: 1)
        )
    }
}

struct ContactButton: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .frame(width: 40)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.headline)
                    Text(subtitle)
                        .font(.caption)
                }

                Spacer()

                Image(systemName: "arrow.right")
            }
            .padding()
            .background(color.opacity(0.1))
            .foregroundColor(color)
            .cornerRadius(12)
        }
    }
}

#Preview {
    ServicesView()
}
