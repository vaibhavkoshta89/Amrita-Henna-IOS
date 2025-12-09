//
//  PortfolioCategory.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import Foundation

struct PortfolioCategory: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let description: String
}
