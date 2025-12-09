//
//  VideosView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import SwiftUI

struct VideosView: View {
    var appData = AppData.shared

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    VStack(spacing: 8) {
                        Image(systemName: "play.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.red)

                        Text("Free Henna Tutorials")
                            .font(.title2)
                            .fontWeight(.bold)

                        Text("Learn traditional and contemporary henna designs")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding()

                    // Video List
                    ForEach(appData.videoTutorials) { video in
                        VideoCard(video: video)
                    }

                    // YouTube CTA
                    VStack(spacing: 16) {
                        Divider()
                            .padding(.vertical)

                        Text("Want More?")
                            .font(.title3)
                            .fontWeight(.bold)

                        Text("Subscribe to our YouTube channel for regular updates and new tutorials")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)

                        Button(action: {
                            if let url = URL(string: "https://youtube.com/@amritahenna") {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            HStack {
                                Image(systemName: "play.rectangle.fill")
                                    .font(.title2)
                                Text("Visit YouTube Channel")
                                    .font(.headline)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                }
                .padding()
            }
            .navigationTitle("Tutorials")
        }
    }
}

struct VideoCard: View {
    let video: VideoTutorial

    var body: some View {
        Button(action: {
            if let url = URL(string: video.youtubeURL) {
                UIApplication.shared.open(url)
            }
        }) {
            VStack(alignment: .leading, spacing: 12) {
                // Thumbnail
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(LinearGradient(
                            colors: [.red.opacity(0.6), .orange.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(height: 200)

                    VStack {
                        Image(systemName: "play.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.white)

                        Text(video.title)
                            .font(.headline)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                }

                // Description
                VStack(alignment: .leading, spacing: 6) {
                    Text(video.title)
                        .font(.headline)
                        .foregroundColor(.primary)

                    Text(video.description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(3)

                    HStack {
                        Image(systemName: "play.rectangle")
                        Text("Watch on YouTube")
                        Spacer()
                        Image(systemName: "arrow.up.right")
                    }
                    .font(.caption)
                    .foregroundColor(.blue)
                }
                .padding(.horizontal, 4)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.gray.opacity(0.1))
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    VideosView()
}
