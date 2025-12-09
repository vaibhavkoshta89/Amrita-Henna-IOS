//
//  SmartImageView.swift
//  Amrita-Henna-IOS
//
//  Smart image loader that tries:
//  1. Bundled image (Assets.xcassets) - fast, offline
//  2. Remote URL (Cloudinary/Firebase) - can update anytime
//  3. Fallback placeholder - if nothing works
//

import SwiftUI

struct SmartImageView: View {
    let imageName: String
    let fallbackIcon: String
    let contentMode: ContentMode

    init(
        _ imageName: String,
        fallbackIcon: String = "photo",
        contentMode: ContentMode = .fill
    ) {
        self.imageName = imageName
        self.fallbackIcon = fallbackIcon
        self.contentMode = contentMode
    }

    var body: some View {
        Group {
            // Try 1: Check if image exists in Assets.xcassets (bundled)
            if let _ = UIImage(named: imageName) {
                Image(imageName)
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
            }
            // Try 2: Check if it's a remote URL
            else if imageName.starts(with: "http") {
                AsyncImage(url: URL(string: imageName)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: contentMode)
                    case .failure:
                        fallbackPlaceholder
                    @unknown default:
                        fallbackPlaceholder
                    }
                }
            }
            // Try 3: Check remote image config
            else if let remoteURL = ImageConfig.shared.getImageURL(for: imageName) {
                AsyncImage(url: remoteURL) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: contentMode)
                    case .failure:
                        fallbackPlaceholder
                    @unknown default:
                        fallbackPlaceholder
                    }
                }
            }
            // Try 4: Show placeholder
            else {
                fallbackPlaceholder
            }
        }
    }

    private var fallbackPlaceholder: some View {
        Image(systemName: fallbackIcon)
            .resizable()
            .scaledToFit()
            .foregroundColor(.gray.opacity(0.5))
            .padding()
            .background(Color.gray.opacity(0.1))
    }
}

// MARK: - Image Configuration Manager

class ImageConfig: ObservableObject {
    static let shared = ImageConfig()

    // EASY UPDATE METHOD:
    // Just change these URLs and all users see new images immediately!
    // No app update needed!

    @Published var imageURLs: [String: String] = [
        // Portfolio Category Images
        // Replace with your Cloudinary/Firebase URLs
        "bridal_main": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "party_main": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "feet_main": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "mandala_main": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "strips_main": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "stains_main": "https://res.cloudinary.com/demo/image/upload/sample.jpg",

        // Gallery Images (numbered)
        "bridal_1": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "bridal_2": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "bridal_3": "https://res.cloudinary.com/demo/image/upload/sample.jpg",

        // Home Screen
        "home_hero": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "featured_1": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "featured_2": "https://res.cloudinary.com/demo/image/upload/sample.jpg",
        "featured_3": "https://res.cloudinary.com/demo/image/upload/sample.jpg"
    ]

    // Optional: Load from remote JSON file
    private let remoteConfigURL = "https://your-backend-url/api/images/config"

    func getImageURL(for key: String) -> URL? {
        // Check if we have a remote URL for this image
        if let urlString = imageURLs[key] {
            return URL(string: urlString)
        }
        return nil
    }

    // Load image config from server (optional)
    func loadRemoteConfig() async {
        guard let url = URL(string: remoteConfigURL) else { return }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let config = try JSONDecoder().decode([String: String].self, from: data)

            await MainActor.run {
                self.imageURLs = config
            }
        } catch {
            print("Failed to load remote image config: \(error)")
            // Use default URLs from above
        }
    }
}

// MARK: - Convenience Extensions

extension Image {
    static func smart(
        _ name: String,
        fallbackIcon: String = "photo"
    ) -> some View {
        SmartImageView(name, fallbackIcon: fallbackIcon)
    }
}

// MARK: - Usage Examples

#Preview {
    VStack(spacing: 20) {
        // Example 1: Try bundled first, then remote
        SmartImageView("bridal_main")
            .frame(width: 200, height: 200)
            .clipShape(RoundedRectangle(cornerRadius: 12))

        // Example 2: Direct URL
        SmartImageView("https://picsum.photos/400")
            .frame(width: 200, height: 200)
            .clipShape(Circle())

        // Example 3: With custom fallback
        SmartImageView("nonexistent", fallbackIcon: "heart.fill")
            .frame(width: 200, height: 200)
    }
    .padding()
}
