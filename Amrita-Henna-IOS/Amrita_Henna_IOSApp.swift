//
//  Amrita_Henna_IOSApp.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import SwiftUI
import SwiftData

@main
struct Amrita_Henna_IOSApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
