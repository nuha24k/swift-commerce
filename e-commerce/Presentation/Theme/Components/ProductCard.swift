//
//  ProductCard.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

public struct ProductCard: View {
    let product: Product
    let onAddToCart: () -> Void
    
    @Environment(\.colorScheme) private var colorScheme
    @Bindable private var favoriteManager = FavoriteManager.shared
    
    public init(product: Product, onAddToCart: @escaping () -> Void) {
        self.product = product
        self.onAddToCart = onAddToCart
    }

    private var isFavorite: Bool {
        favoriteManager.isFavorite(productId: product.id)
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 1. Apple.com Style Hero Image Box (Neutral background, object padding, corner radius 18)
            ZStack(alignment: .topTrailing) {
                ZStack {
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color(uiColor: .secondarySystemBackground))

                    AsyncImage(url: URL(string: product.imageURL)) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .padding(16)
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(height: 140)
                }
                .frame(height: 160)
                .frame(maxWidth: .infinity)

                // Top Left "NEW" Pill Badge
                if product.isNewRelease {
                    HStack {
                        Text("NEW")
                            .font(.caption2.weight(.bold))
                            .tracking(0.5)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(AppleTheme.appleBlue)
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                        Spacer()
                    }
                    .padding(10)
                }

                // Favorite Heart Button
                Button(action: {
                    AppleTheme.haptic(.light)
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        favoriteManager.toggleFavorite(productId: product.id)
                    }
                }) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .font(.caption.weight(.semibold))
                        .foregroundColor(isFavorite ? .red : .secondary)
                        .frame(width: 32, height: 32)
                        .background(
                            Circle()
                                .fill(Color(uiColor: .tertiarySystemBackground))
                        )
                }
                .padding(10)
                .buttonStyle(PlainButtonStyle())
                .accessibilityLabel(isFavorite ? "Remove from favorites" : "Add to favorites")
            }

            // 2. Color Swatches Dots
            if !product.colors.isEmpty {
                HStack(spacing: 6) {
                    ForEach(product.colors.prefix(4)) { color in
                        Circle()
                            .fill(AppleTheme.hexColor(color.hexCode))
                            .frame(width: 10, height: 10)
                            .overlay(
                                Circle()
                                    .stroke(Color.primary.opacity(0.15), lineWidth: 0.8)
                            )
                    }
                }
                .padding(.top, 2)
            }

            // 3. SF Pro Semantic Typography & Details
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .lineLimit(1)

                Text(product.tagLine)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                    .lineSpacing(3)
            }

            Spacer(minLength: 4)

            // 4. Price & "Beli >" Link Row
            HStack(alignment: .center) {
                Text(product.formattedPrice)
                    .font(.callout.weight(.semibold))
                    .monospacedDigit()
                    .foregroundColor(.primary)

                Spacer()

                Button(action: {
                    AppleTheme.haptic(.medium)
                    onAddToCart()
                }) {
                    HStack(spacing: 3) {
                        Text("Beli")
                            .font(.subheadline.weight(.semibold))
                        Image(systemName: "chevron.right")
                            .font(.caption2.weight(.bold))
                    }
                    .foregroundColor(AppleTheme.appleBlue)
                }
                .buttonStyle(PlainButtonStyle())
                .accessibilityLabel("Beli \(product.name)")
            }
            .padding(.top, 4)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(uiColor: .systemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color(uiColor: .separator).opacity(0.3), lineWidth: 0.5)
        )
    }
}

