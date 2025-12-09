//
//  PortfolioView.swift
//  Amrita-Henna-IOS
//
//  Created by Vaibhav Koshta on 12/8/25.
//

import SwiftUI

struct PortfolioView: View {
    var appData = AppData.shared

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
                            NavigationLink(destination: GalleryDetailView(category: category)) {
                                PortfolioCategoryCard(category: category)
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

struct PortfolioCategoryCard: View {
    let category: PortfolioCategory

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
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
}

struct GalleryDetailView: View {
    let category: PortfolioCategory

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(0..<12) { index in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(LinearGradient(
                            colors: [.orange.opacity(0.4), .pink.opacity(0.4)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .aspectRatio(1, contentMode: .fit)
                        .overlay(
                            Image(systemName: "photo")
                                .foregroundColor(.white.opacity(0.8))
                        )
                }
            }
            .padding()
        }
        .navigationTitle(category.name)
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    PortfolioView()
}
