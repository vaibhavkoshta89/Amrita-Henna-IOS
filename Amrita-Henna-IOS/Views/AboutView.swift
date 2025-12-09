//
//  AboutView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import SwiftUI

struct AboutView: View {
    var appData = AppData.shared

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Section
                    VStack(spacing: 16) {
                        Circle()
                            .fill(LinearGradient(
                                colors: [.orange, .pink],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ))
                            .frame(width: 120, height: 120)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .font(.system(size: 50))
                                    .foregroundColor(.white)
                            )

                        Text("Amrita")
                            .font(.title)
                            .fontWeight(.bold)

                        Text("Professional Henna Artist")
                            .font(.headline)
                            .foregroundColor(.secondary)

                        HStack(spacing: 20) {
                            Label("20+ Years", systemImage: "star.fill")
                                .font(.subheadline)
                                .foregroundColor(.orange)

                            Label("Orlando, FL", systemImage: "mappin.circle.fill")
                                .font(.subheadline)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding(.top)

                    // About Text
                    VStack(alignment: .leading, spacing: 16) {
                        Text("About Amrita")
                            .font(.title2)
                            .fontWeight(.bold)

                        Text(appData.aboutText)
                            .font(.body)
                            .foregroundColor(.primary)
                            .lineSpacing(6)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.gray.opacity(0.1))
                    )
                    .padding(.horizontal)

                    // Specialties
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Specialties")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.horizontal)

                        VStack(spacing: 12) {
                            SpecialtyRow(icon: "heart.fill", text: "Indian Bridal Henna", color: .pink)
                            SpecialtyRow(icon: "paintbrush.fill", text: "Custom Design Creation", color: .purple)
                            SpecialtyRow(icon: "sparkles", text: "Traditional & Contemporary Styles", color: .orange)
                            SpecialtyRow(icon: "star.fill", text: "Meticulous Craftsmanship", color: .yellow)
                        }
                        .padding(.horizontal)
                    }

                    // Social Media
                    VStack(spacing: 16) {
                        Text("Connect With Me")
                            .font(.title2)
                            .fontWeight(.bold)

                        VStack(spacing: 12) {
                            SocialButton(
                                icon: "camera.fill",
                                platform: "Instagram",
                                handle: appData.contactInfo.instagram,
                                color: .purple,
                                url: "https://instagram.com/amritahenna"
                            )

                            SocialButton(
                                icon: "play.rectangle.fill",
                                platform: "YouTube",
                                handle: appData.contactInfo.youtube,
                                color: .red,
                                url: "https://youtube.com/@amritahenna"
                            )

                            SocialButton(
                                icon: "f.circle.fill",
                                platform: "Facebook",
                                handle: appData.contactInfo.facebook,
                                color: .blue,
                                url: "https://facebook.com/amritahenna"
                            )
                        }
                        .padding(.horizontal)
                    }
                    .padding(.vertical)
                }
                .padding(.vertical)
            }
            .navigationTitle("About")
        }
    }
}

struct SpecialtyRow: View {
    let icon: String
    let text: String
    let color: Color

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
                .frame(width: 40)

            Text(text)
                .font(.body)

            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(12)
    }
}

struct SocialButton: View {
    let icon: String
    let platform: String
    let handle: String
    let color: Color
    let url: String

    var body: some View {
        Button(action: {
            if let url = URL(string: url) {
                UIApplication.shared.open(url)
            }
        }) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .frame(width: 40)

                VStack(alignment: .leading, spacing: 2) {
                    Text(platform)
                        .font(.headline)
                    Text(handle)
                        .font(.caption)
                }

                Spacer()

                Image(systemName: "arrow.up.right")
            }
            .padding()
            .background(color.opacity(0.1))
            .foregroundColor(color)
            .cornerRadius(12)
        }
    }
}

#Preview {
    AboutView()
}
