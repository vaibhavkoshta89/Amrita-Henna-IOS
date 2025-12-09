//
//  PortfolioView_WithImages.swift
//  Amrita-Henna-IOS
//
//  Updated version that supports real images
//  Rename to PortfolioView.swift to use
//

import SwiftUI

struct PortfolioView_WithImages: View {
    @ObservedObject var appData = AppData.shared

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Explore our diverse collection of henna designs")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)

                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(appData.portfolioCategories) { category in
                            NavigationLink(destination: GalleryDetailView_WithImages(category: category)) {
                                PortfolioCategoryCard_WithImages(category: category)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("Portfolio")
        }
    }
}

struct PortfolioCategoryCard_WithImages: View {
    let category: PortfolioCategory

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Try to load image from Assets, fallback to gradient
            if let uiImage = UIImage(named: category.imageName) {
                // Image exists in Assets.xcassets
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 150)
                    .clipped()
                    .cornerRadius(12)
            } else if category.imageName.starts(with: "http") {
                // Remote URL
                AsyncImage(url: URL(string: category.imageName)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(height: 150)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(height: 150)
                            .clipped()
                    case .failure:
                        // Fallback to gradient if image fails to load
                        gradientPlaceholder
                    @unknown default:
                        gradientPlaceholder
                    }
                }
                .frame(height: 150)
                .cornerRadius(12)
            } else {
                // No image found, use gradient placeholder
                gradientPlaceholder
            }

            Text(category.name)
                .font(.headline)
                .foregroundColor(.primary)
                .lineLimit(2)

            Text(category.description)
                .font(.caption)
                .foregroundColor(.secondary)
                .lineLimit(2)
        }
        .padding(8)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(16)
    }

    private var gradientPlaceholder: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(LinearGradient(
                colors: [.orange.opacity(0.6), .pink.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ))
            .frame(height: 150)
            .overlay(
                Image(systemName: "photo.stack")
                    .font(.system(size: 40))
                    .foregroundColor(.white)
            )
    }
}

struct GalleryDetailView_WithImages: View {
    let category: PortfolioCategory

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    // Sample images - replace with your actual images
    var galleryImages: [String] {
        // Check if we have specific images for this category
        // Format: "bridal_1", "bridal_2", etc.
        let baseImageName = category.imageName.replacingOccurrences(of: "_main", with: "")

        // Try to find images numbered 1-12
        var images: [String] = []
        for i in 1...12 {
            let imageName = "\(baseImageName)_\(i)"
            if UIImage(named: imageName) != nil {
                images.append(imageName)
            }
        }

        // If no images found, return placeholder names
        if images.isEmpty {
            return Array(repeating: category.imageName, count: 12)
        }

        return images
    }

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(galleryImages.indices, id: \.self) { index in
                    let imageName = galleryImages[index]

                    if let uiImage = UIImage(named: imageName) {
                        // Real image from Assets
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: (UIScreen.main.bounds.width - 48) / 3, height: (UIScreen.main.bounds.width - 48) / 3)
                            .clipped()
                            .cornerRadius(8)
                            .onTapGesture {
                                // Could add full-screen image viewer here
                            }
                    } else if imageName.starts(with: "http") {
                        // Remote image
                        AsyncImage(url: URL(string: imageName)) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                            case .empty:
                                ProgressView()
                            case .failure:
                                placeholderImage
                            @unknown default:
                                placeholderImage
                            }
                        }
                        .frame(width: (UIScreen.main.bounds.width - 48) / 3, height: (UIScreen.main.bounds.width - 48) / 3)
                        .clipped()
                        .cornerRadius(8)
                    } else {
                        // Placeholder
                        placeholderImage
                            .frame(width: (UIScreen.main.bounds.width - 48) / 3, height: (UIScreen.main.bounds.width - 48) / 3)
                    }
                }
            }
            .padding()
        }
        .navigationTitle(category.name)
        .navigationBarTitleDisplayMode(.large)
    }

    private var placeholderImage: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(LinearGradient(
                colors: [.orange.opacity(0.4), .pink.opacity(0.4)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ))
            .overlay(
                Image(systemName: "photo")
                    .foregroundColor(.white.opacity(0.8))
            )
    }
}

#Preview {
    PortfolioView_WithImages()
}
