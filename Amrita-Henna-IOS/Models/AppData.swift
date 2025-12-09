//
//  AppData.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import Foundation
import Observation

@Observable
class AppData {
    static let shared = AppData()

    let services: [Service] = [
        Service(
            name: "Bridal Henna",
            description: "Celebrating art and tradition with intricate bridal designs",
            startingPrice: "$300",
            icon: "heart.circle.fill"
        ),
        Service(
            name: "Wedding Henna Parties",
            description: "Group henna application for wedding festivities",
            startingPrice: "Contact for pricing",
            icon: "person.3.fill"
        ),
        Service(
            name: "Individual Appointments",
            description: "Walk-in or scheduled single henna applications",
            startingPrice: "$20",
            icon: "person.fill"
        ),
        Service(
            name: "Jagua Tattoo",
            description: "Temporary tattoo alternative using natural jagua dye",
            startingPrice: "$25",
            icon: "paintbrush.fill"
        ),
        Service(
            name: "Other Henna Parties",
            description: "Baby showers, birthdays, prom events, and celebrations",
            startingPrice: "Contact for pricing",
            icon: "gift.fill"
        )
    ]

    let portfolioCategories: [PortfolioCategory] = [
        PortfolioCategory(
            name: "Bridal Henna",
            imageName: "bridal",
            description: "Wedding-specific mehndi designs"
        ),
        PortfolioCategory(
            name: "Henna Party Designs",
            imageName: "party",
            description: "Group event and celebration work"
        ),
        PortfolioCategory(
            name: "Henna Stains",
            imageName: "stains",
            description: "Examples of staining results and longevity"
        ),
        PortfolioCategory(
            name: "Feet Henna",
            imageName: "feet",
            description: "Designs specifically for feet"
        ),
        PortfolioCategory(
            name: "Simple Strip Designs",
            imageName: "strips",
            description: "Minimalist linear pattern work"
        ),
        PortfolioCategory(
            name: "Mandala Designs",
            imageName: "mandala",
            description: "Geometric and circular pattern styles"
        )
    ]

    let videoTutorials: [VideoTutorial] = [
        VideoTutorial(
            title: "Rajasthani Bridal Mehndi",
            description: "Designs for full hands and feet, emphasizing traditional Marwari mehendi styles",
            thumbnailName: "rajasthani",
            youtubeURL: "https://youtube.com/@amritahenna"
        ),
        VideoTutorial(
            title: "Mehendi Mandalas",
            description: "Instructions for drawing basic mandala types and round-shaped designs",
            thumbnailName: "mandala_tutorial",
            youtubeURL: "https://youtube.com/@amritahenna"
        ),
        VideoTutorial(
            title: "Arabic Henna Mehndi",
            description: "Professional techniques for applying Arabic-style henna",
            thumbnailName: "arabic",
            youtubeURL: "https://youtube.com/@amritahenna"
        ),
        VideoTutorial(
            title: "Mandala Designs",
            description: "Latest Indian mandala mehandi patterns and traditional designs",
            thumbnailName: "mandala_designs",
            youtubeURL: "https://youtube.com/@amritahenna"
        )
    ]

    let contactInfo = ContactInfo(
        email: "amritahenna@gmail.com",
        phone: "+1 (352) 277-1906",
        location: "Orlando, FL",
        instagram: "@amritahenna",
        youtube: "@amritahenna",
        facebook: "amritahenna"
    )

    let aboutText = """
    With over 20 years of professional experience, Amrita is a dedicated henna artist based in Orlando, FL. Her passion for the craft was sparked in childhood by Indian cultural traditions and has evolved into a specialized bridal practice.

    She focuses on Indian bridal henna, creating intricate, custom designs that reflect each bride's individuality and personality. Her work emphasizes both traditional motifs and contemporary styles tailored to client preferences.

    Amrita is committed to making each bride feel unique and celebrated on her special day. She views henna as an experiential component of the bridal journey, not merely aesthetic decoration, and is known for her meticulous craftsmanship and cultural authenticity.
    """
}

struct ContactInfo {
    let email: String
    let phone: String
    let location: String
    let instagram: String
    let youtube: String
    let facebook: String
}
