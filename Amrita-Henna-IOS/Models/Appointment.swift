//
//  Appointment.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/9/25.
//

import Foundation

struct Appointment: Codable, Identifiable {
    let id: String
    let customerName: String
    let email: String
    let phone: String
    let serviceType: String
    let appointmentDate: Date
    let appointmentTime: String
    let location: String
    let notes: String?
    let status: AppointmentStatus
    let totalPrice: String?
    let depositPaid: Bool
    let designPreferences: String?
    let estimatedDuration: String?
    let createdAt: Date
    let updatedAt: Date

    enum CodingKeys: String, CodingKey {
        case id
        case customerName
        case email
        case phone
        case serviceType
        case appointmentDate
        case appointmentTime
        case location
        case notes
        case status
        case totalPrice
        case depositPaid
        case designPreferences
        case estimatedDuration
        case createdAt
        case updatedAt
    }
}

enum AppointmentStatus: String, Codable {
    case pending = "Pending"
    case confirmed = "Confirmed"
    case completed = "Completed"
    case cancelled = "Cancelled"

    var color: String {
        switch self {
        case .pending: return "orange"
        case .confirmed: return "green"
        case .completed: return "blue"
        case .cancelled: return "red"
        }
    }

    var icon: String {
        switch self {
        case .pending: return "clock.fill"
        case .confirmed: return "checkmark.circle.fill"
        case .completed: return "checkmark.seal.fill"
        case .cancelled: return "xmark.circle.fill"
        }
    }
}

// For creating new appointments
struct CreateAppointmentRequest: Codable {
    let customerName: String
    let email: String
    let phone: String
    let serviceType: String
    let appointmentDate: String // ISO8601 format
    let appointmentTime: String
    let location: String
    let notes: String?
    let status: String
    let totalPrice: String?
    let depositPaid: Bool
    let designPreferences: String?
    let estimatedDuration: String?
}

// For updating appointments
struct UpdateAppointmentRequest: Codable {
    let appointmentDate: String?
    let appointmentTime: String?
    let location: String?
    let notes: String?
    let status: String?
    let totalPrice: String?
    let depositPaid: Bool?
    let designPreferences: String?
    let estimatedDuration: String?
}
