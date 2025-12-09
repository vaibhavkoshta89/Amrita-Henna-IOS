//
//  Service.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import Foundation

struct Service: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let startingPrice: String
    let icon: String
}
