//
//  VideoTutorial.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import Foundation

struct VideoTutorial: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let thumbnailName: String
    let youtubeURL: String
}
