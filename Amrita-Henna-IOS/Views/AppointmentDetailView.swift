//
//  AppointmentDetailView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/9/25.
//

import SwiftUI

struct AppointmentDetailView: View {
    let appointment: Appointment

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Status Card
                VStack(spacing: 16) {
                    Image(systemName: appointment.status.icon)
                        .font(.system(size: 60))
                        .foregroundColor(statusColor)

                    Text(appointment.status.rawValue)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(statusColor)

                    if appointment.status == .confirmed {
                        Text("We're excited to see you!")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(statusColor.opacity(0.1))
                .cornerRadius(16)

                // Service Details
                DetailSection(title: "Service Details") {
                    DetailRow(
                        icon: "sparkles",
                        label: "Service",
                        value: appointment.serviceType,
                        color: .orange
                    )

                    if let price = appointment.totalPrice {
                        DetailRow(
                            icon: "dollarsign.circle",
                            label: "Price",
                            value: price,
                            color: .green
                        )
                    }

                    if let duration = appointment.estimatedDuration {
                        DetailRow(
                            icon: "clock",
                            label: "Duration",
                            value: duration,
                            color: .blue
                        )
                    }

                    DetailRow(
                        icon: appointment.depositPaid ? "checkmark.circle" : "xmark.circle",
                        label: "Deposit",
                        value: appointment.depositPaid ? "Paid" : "Not Paid",
                        color: appointment.depositPaid ? .green : .orange
                    )
                }

                // Appointment Details
                DetailSection(title: "Date & Time") {
                    DetailRow(
                        icon: "calendar",
                        label: "Date",
                        value: appointment.appointmentDate.formatted(date: .long, time: .omitted),
                        color: .blue
                    )

                    DetailRow(
                        icon: "clock.fill",
                        label: "Time",
                        value: appointment.appointmentTime,
                        color: .purple
                    )

                    DetailRow(
                        icon: "mappin.circle.fill",
                        label: "Location",
                        value: appointment.location,
                        color: .red
                    )
                }

                // Design Preferences
                if let preferences = appointment.designPreferences, !preferences.isEmpty {
                    DetailSection(title: "Design Preferences") {
                        Text(preferences)
                            .font(.body)
                            .foregroundColor(.primary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                    }
                }

                // Notes
                if let notes = appointment.notes, !notes.isEmpty {
                    DetailSection(title: "Additional Notes") {
                        Text(notes)
                            .font(.body)
                            .foregroundColor(.primary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                    }
                }

                // Contact Information
                DetailSection(title: "Your Information") {
                    DetailRow(
                        icon: "person.fill",
                        label: "Name",
                        value: appointment.customerName,
                        color: .indigo
                    )

                    DetailRow(
                        icon: "envelope.fill",
                        label: "Email",
                        value: appointment.email,
                        color: .blue
                    )

                    DetailRow(
                        icon: "phone.fill",
                        label: "Phone",
                        value: appointment.phone,
                        color: .green
                    )
                }

                // Actions
                if appointment.status == .confirmed {
                    VStack(spacing: 12) {
                        Text("Need to make changes?")
                            .font(.headline)

                        HStack(spacing: 12) {
                            Button(action: {
                                if let url = URL(string: "tel://3522771906") {
                                    UIApplication.shared.open(url)
                                }
                            }) {
                                HStack {
                                    Image(systemName: "phone.fill")
                                    Text("Call Us")
                                }
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                            }

                            Button(action: {
                                if let url = URL(string: "mailto:amritahenna@gmail.com") {
                                    UIApplication.shared.open(url)
                                }
                            }) {
                                HStack {
                                    Image(systemName: "envelope.fill")
                                    Text("Email Us")
                                }
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                            }
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(16)
                }

                // Booking Reference
                VStack(spacing: 8) {
                    Text("Booking Reference")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(appointment.id.uppercased())
                        .font(.system(.caption, design: .monospaced))
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(6)
                }
            }
            .padding()
        }
        .navigationTitle("Appointment Details")
        .navigationBarTitleDisplayMode(.large)
    }

    var statusColor: Color {
        switch appointment.status {
        case .pending: return .orange
        case .confirmed: return .green
        case .completed: return .blue
        case .cancelled: return .red
        }
    }
}

struct DetailSection<Content: View>: View {
    let title: String
    let content: Content

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title3)
                .fontWeight(.bold)

            VStack(spacing: 12) {
                content
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct DetailRow: View {
    let icon: String
    let label: String
    let value: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text(value)
                    .font(.body)
                    .fontWeight(.medium)
            }

            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(8)
    }
}

#Preview {
    NavigationView {
        AppointmentDetailView(appointment: Appointment(
            id: "ABC123",
            customerName: "Jane Doe",
            email: "jane@example.com",
            phone: "(352) 277-1906",
            serviceType: "Bridal Henna",
            appointmentDate: Date(),
            appointmentTime: "2:00 PM",
            location: "Orlando, FL",
            notes: "Please bring design inspiration photos",
            status: .confirmed,
            totalPrice: "$350",
            depositPaid: true,
            designPreferences: "Traditional Indian bridal design with peacock motifs",
            estimatedDuration: "3-4 hours",
            createdAt: Date(),
            updatedAt: Date()
        ))
    }
}
