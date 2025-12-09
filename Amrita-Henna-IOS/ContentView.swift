//
//  ContentView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            PortfolioView()
                .tabItem {
                    Label("Portfolio", systemImage: "photo.stack.fill")
                }

            ServicesView()
                .tabItem {
                    Label("Services", systemImage: "list.bullet.clipboard.fill")
                }

            VideosView()
                .tabItem {
                    Label("Videos", systemImage: "play.rectangle.fill")
                }

            AboutView()
                .tabItem {
                    Label("About", systemImage: "person.circle.fill")
                }

            ContactView()
                .tabItem {
                    Label("Contact", systemImage: "phone.fill")
                }

            MyAppointmentsView()
                .tabItem {
                    Label("My Appointments", systemImage: "calendar.badge.clock")
                }
        }
        .accentColor(.orange)
    }
}

#Preview {
    ContentView()
}
