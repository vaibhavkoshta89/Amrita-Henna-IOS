//
//  AppointmentService.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/9/25.
//

import Foundation

class AppointmentService {
    static let shared = AppointmentService()

    private init() {}

    struct AppointmentResponse: Codable {
        let success: Bool
        let appointments: [AppointmentData]?
        let message: String?
    }

    struct AppointmentData: Codable {
        let id: String
        let customerName: String
        let email: String
        let phone: String
        let serviceType: String
        let appointmentDate: String
        let appointmentTime: String
        let location: String
        let notes: String?
        let status: String
        let totalPrice: String?
        let depositPaid: Bool
        let designPreferences: String?
        let estimatedDuration: String?
        let createdAt: String
        let updatedAt: String
    }

    // MARK: - User Methods

    // Lookup appointments by email
    func lookupAppointmentsByEmail(_ email: String) async throws -> [Appointment] {
        guard let url = URL(string: "\(APIConfig.baseURL)/api/appointments/lookup?email=\(email.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let appointmentResponse = try JSONDecoder().decode(AppointmentResponse.self, from: data)

        return try appointmentResponse.appointments?.compactMap { data in
            try convertToAppointment(data)
        } ?? []
    }

    // Lookup appointments by phone
    func lookupAppointmentsByPhone(_ phone: String) async throws -> [Appointment] {
        guard let url = URL(string: "\(APIConfig.baseURL)/api/appointments/lookup?phone=\(phone.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let appointmentResponse = try JSONDecoder().decode(AppointmentResponse.self, from: data)

        return try appointmentResponse.appointments?.compactMap { data in
            try convertToAppointment(data)
        } ?? []
    }

    // Lookup appointment by booking code
    func lookupAppointmentByCode(_ code: String) async throws -> Appointment? {
        guard let url = URL(string: "\(APIConfig.baseURL)/api/appointments/\(code)") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            return nil
        }

        let appointmentData = try JSONDecoder().decode(AppointmentData.self, from: data)
        return try convertToAppointment(appointmentData)
    }

    // MARK: - Helper Methods

    private func convertToAppointment(_ data: AppointmentData) throws -> Appointment {
        let dateFormatter = ISO8601DateFormatter()

        guard let appointmentDate = dateFormatter.date(from: data.appointmentDate),
              let createdAt = dateFormatter.date(from: data.createdAt),
              let updatedAt = dateFormatter.date(from: data.updatedAt) else {
            throw NSError(domain: "AppointmentService", code: 0, userInfo: [NSLocalizedDescriptionKey: "Invalid date format"])
        }

        return Appointment(
            id: data.id,
            customerName: data.customerName,
            email: data.email,
            phone: data.phone,
            serviceType: data.serviceType,
            appointmentDate: appointmentDate,
            appointmentTime: data.appointmentTime,
            location: data.location,
            notes: data.notes,
            status: AppointmentStatus(rawValue: data.status) ?? .pending,
            totalPrice: data.totalPrice,
            depositPaid: data.depositPaid,
            designPreferences: data.designPreferences,
            estimatedDuration: data.estimatedDuration,
            createdAt: createdAt,
            updatedAt: updatedAt
        )
    }
}
