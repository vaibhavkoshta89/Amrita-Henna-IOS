//
//  MyAppointmentsView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/9/25.
//

import SwiftUI

struct MyAppointmentsView: View {
    @State private var searchEmail = ""
    @State private var searchPhone = ""
    @State private var bookingCode = ""
    @State private var appointments: [Appointment] = []
    @State private var isLoading = false
    @State private var showError = false
    @State private var errorMessage = ""
    @State private var searchMethod: SearchMethod = .email

    enum SearchMethod: String, CaseIterable {
        case email = "Email"
        case phone = "Phone"
        case code = "Booking Code"
    }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 12) {
                        Image(systemName: "calendar.badge.clock")
                            .font(.system(size: 60))
                            .foregroundColor(.orange)

                        Text("My Appointments")
                            .font(.title)
                            .fontWeight(.bold)

                        Text("View your confirmed henna appointments")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top)

                    // Search Method Picker
                    Picker("Search Method", selection: $searchMethod) {
                        ForEach(SearchMethod.allCases, id: \.self) { method in
                            Text(method.rawValue).tag(method)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    // Search Form
                    VStack(spacing: 16) {
                        switch searchMethod {
                        case .email:
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Enter Your Email")
                                    .font(.headline)

                                TextField("your@email.com", text: $searchEmail)
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                                    .textFieldStyle(CustomTextFieldStyle())
                            }

                        case .phone:
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Enter Your Phone")
                                    .font(.headline)

                                TextField("(123) 456-7890", text: $searchPhone)
                                    .keyboardType(.phonePad)
                                    .textFieldStyle(CustomTextFieldStyle())
                            }

                        case .code:
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Enter Booking Code")
                                    .font(.headline)

                                TextField("ABC123", text: $bookingCode)
                                    .autocapitalization(.allCharacters)
                                    .textFieldStyle(CustomTextFieldStyle())
                            }
                        }

                        Button(action: searchAppointments) {
                            HStack {
                                if isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                }
                                Text(isLoading ? "Searching..." : "Find My Appointments")
                                    .font(.headline)
                                    .fontWeight(.bold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(isSearchValid ? Color.orange : Color.gray)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }
                        .disabled(!isSearchValid || isLoading)
                    }
                    .padding(.horizontal)

                    // Results
                    if !appointments.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Your Appointments (\(appointments.count))")
                                .font(.title2)
                                .fontWeight(.bold)
                                .padding(.horizontal)

                            ForEach(appointments) { appointment in
                                NavigationLink(destination: AppointmentDetailView(appointment: appointment)) {
                                    AppointmentCard(appointment: appointment)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                    } else if !isLoading && (searchEmail.isEmpty && searchPhone.isEmpty && bookingCode.isEmpty) {
                        // Info Box
                        VStack(spacing: 16) {
                            Image(systemName: "info.circle")
                                .font(.system(size: 50))
                                .foregroundColor(.blue)

                            Text("How to Find Your Appointment")
                                .font(.headline)

                            VStack(alignment: .leading, spacing: 12) {
                                InfoRow(
                                    icon: "envelope.fill",
                                    text: "Use the email you provided when booking"
                                )
                                InfoRow(
                                    icon: "phone.fill",
                                    text: "Use your phone number from booking"
                                )
                                InfoRow(
                                    icon: "number.circle.fill",
                                    text: "Use the booking code from your confirmation"
                                )
                            }
                            .padding()
                        }
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(16)
                        .padding(.horizontal)
                    }

                    // Contact Support
                    if !appointments.isEmpty || errorMessage.contains("not found") {
                        VStack(spacing: 12) {
                            Divider()
                                .padding(.vertical)

                            Text("Need Help?")
                                .font(.headline)

                            Text("Contact us if you can't find your appointment")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)

                            HStack(spacing: 12) {
                                Button(action: {
                                    if let url = URL(string: "tel://3522771906") {
                                        UIApplication.shared.open(url)
                                    }
                                }) {
                                    HStack {
                                        Image(systemName: "phone.fill")
                                        Text("Call")
                                    }
                                    .font(.subheadline)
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
                                        Text("Email")
                                    }
                                    .font(.subheadline)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                                }
                            }
                        }
                        .padding()
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Appointments")
            .alert("Error", isPresented: $showError) {
                Button("OK") {}
            } message: {
                Text(errorMessage)
            }
        }
    }

    var isSearchValid: Bool {
        switch searchMethod {
        case .email:
            return !searchEmail.isEmpty && searchEmail.contains("@")
        case .phone:
            return !searchPhone.isEmpty && searchPhone.count >= 10
        case .code:
            return !bookingCode.isEmpty
        }
    }

    func searchAppointments() {
        isLoading = true
        appointments = []

        Task {
            do {
                let results: [Appointment]

                switch searchMethod {
                case .email:
                    results = try await AppointmentService.shared.lookupAppointmentsByEmail(searchEmail)
                case .phone:
                    results = try await AppointmentService.shared.lookupAppointmentsByPhone(searchPhone)
                case .code:
                    if let appointment = try await AppointmentService.shared.lookupAppointmentByCode(bookingCode) {
                        results = [appointment]
                    } else {
                        results = []
                    }
                }

                await MainActor.run {
                    isLoading = false
                    if results.isEmpty {
                        errorMessage = "No appointments found. Please check your information or contact us for help."
                        showError = true
                    } else {
                        appointments = results.sorted { $0.appointmentDate > $1.appointmentDate }
                    }
                }

            } catch {
                await MainActor.run {
                    isLoading = false
                    errorMessage = "Failed to search appointments: \(error.localizedDescription)"
                    showError = true
                }
            }
        }
    }
}

struct AppointmentCard: View {
    let appointment: Appointment

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Status Badge
            HStack {
                Label(appointment.status.rawValue, systemImage: appointment.status.icon)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(statusColor)

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
            }

            Divider()

            // Service Info
            HStack(spacing: 12) {
                Image(systemName: "sparkles")
                    .font(.title2)
                    .foregroundColor(.orange)
                    .frame(width: 40)

                VStack(alignment: .leading, spacing: 4) {
                    Text(appointment.serviceType)
                        .font(.headline)
                    Text(appointment.customerName)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            // Date & Time
            HStack(spacing: 12) {
                Image(systemName: "calendar")
                    .foregroundColor(.blue)
                    .frame(width: 40)

                VStack(alignment: .leading, spacing: 4) {
                    Text(appointment.appointmentDate, style: .date)
                        .font(.subheadline)
                        .fontWeight(.medium)
                    Text(appointment.appointmentTime)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            // Location
            HStack(spacing: 12) {
                Image(systemName: "mappin.circle")
                    .foregroundColor(.red)
                    .frame(width: 40)

                Text(appointment.location)
                    .font(.subheadline)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(16)
        .padding(.horizontal)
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

struct InfoRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 24)

            Text(text)
                .font(.subheadline)
                .foregroundColor(.primary)
        }
    }
}

#Preview {
    MyAppointmentsView()
}
