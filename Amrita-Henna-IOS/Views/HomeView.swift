//
//  HomeView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import SwiftUI

struct HomeView: View {
    var appData = AppData.shared

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Hero Section
                    VStack(spacing: 12) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 60))
                            .foregroundColor(.orange)

                        Text("Amrita Henna")
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Text("Bridal & Personal Henna Artistry")
                            .font(.title3)
                            .foregroundColor(.secondary)

                        Text("Orlando, FL")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 32)

                    // Featured Image
                    RoundedRectangle(cornerRadius: 16)
                        .fill(LinearGradient(
                            colors: [.orange.opacity(0.3), .pink.opacity(0.3)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(height: 240)
                        .overlay(
                            VStack {
                                Image(systemName: "hand.raised.fill")
                                    .font(.system(size: 80))
                                    .foregroundColor(.white)
                                Text("20+ Years of Experience")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            }
                        )
                        .padding(.horizontal)

                    // Quick Info
                    VStack(alignment: .leading, spacing: 16) {
                        Text("What We Offer")
                            .font(.title2)
                            .fontWeight(.bold)

                        InfoCard(
                            icon: "heart.circle.fill",
                            title: "Bridal Henna",
                            description: "Starting at $300",
                            color: .pink
                        )

                        InfoCard(
                            icon: "person.3.fill",
                            title: "Henna Parties",
                            description: "Perfect for celebrations",
                            color: .purple
                        )

                        InfoCard(
                            icon: "play.circle.fill",
                            title: "Free Tutorials",
                            description: "Learn henna art online",
                            color: .orange
                        )
                    }
                    .padding(.horizontal)

                    // Instagram Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Follow on Instagram")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.horizontal)

                        HStack(spacing: 12) {
                            ForEach(0..<3) { index in
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.gray.opacity(0.2))
                                    .frame(height: 120)
                                    .overlay(
                                        Image(systemName: "photo")
                                            .foregroundColor(.gray)
                                    )
                            }
                        }
                        .padding(.horizontal)

                        Button(action: {
                            if let url = URL(string: "https://instagram.com/amritahenna") {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            HStack {
                                Image(systemName: "camera.fill")
                                Text("@amritahenna")
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [.purple, .pink, .orange],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }
                        .padding(.horizontal)
                    }

                    // Contact CTA
                    VStack(spacing: 8) {
                        Text("Ready to book your appointment?")
                            .font(.headline)

                        HStack(spacing: 16) {
                            Button(action: {
                                if let url = URL(string: "tel://\(appData.contactInfo.phone.replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "(", with: "").replacingOccurrences(of: ")", with: "").replacingOccurrences(of: "-", with: ""))") {
                                    UIApplication.shared.open(url)
                                }
                            }) {
                                HStack {
                                    Image(systemName: "phone.fill")
                                    Text("Call")
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                            }

                            Button(action: {
                                if let url = URL(string: "mailto:\(appData.contactInfo.email)") {
                                    UIApplication.shared.open(url)
                                }
                            }) {
                                HStack {
                                    Image(systemName: "envelope.fill")
                                    Text("Email")
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.vertical)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct InfoCard: View {
    let icon: String
    let title: String
    let description: String
    let color: Color

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 32))
                .foregroundColor(color)
                .frame(width: 50)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    HomeView()
}
