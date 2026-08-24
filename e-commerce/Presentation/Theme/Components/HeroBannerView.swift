//
//  HeroBannerView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

public struct HeroBannerView: View {
    let product: Product
    let onTap: () -> Void
    
    @Environment(\.colorScheme) private var colorScheme

    public init(product: Product, onTap: @escaping () -> Void) {
        self.product = product
        self.onTap = onTap
    }

    public var body: some View {
        Button(action: {
            AppleTheme.haptic(.medium)
            onTap()
        }) {
            ZStack(alignment: .leading) {
                // Background Studio Stage with semantic color
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color(uiColor: .secondarySystemBackground))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .stroke(Color(uiColor: .separator).opacity(0.3), lineWidth: 0.5)
                    )

                HStack(spacing: 0) {
                    // Left Text Column
                    VStack(alignment: .leading, spacing: 6) {
                        Text("FEATURED RELEASE")
                            .font(.caption2.weight(.bold))
                            .tracking(1.2)
                            .foregroundColor(AppleTheme.appleBlue)

                        Text(product.name)
                            .font(.title2.weight(.bold))
                            .foregroundColor(.primary)
                            .lineLimit(1)

                        Text(product.tagLine)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(2)

                        HStack(spacing: 4) {
                            Text("From \(product.formattedPrice)")
                                .font(.callout.weight(.semibold))
                                .monospacedDigit()
                                .foregroundColor(.primary)
                            
                            Image(systemName: "chevron.right")
                                .font(.caption2.weight(.bold))
                                .foregroundColor(AppleTheme.appleBlue)
                        }
                        .padding(.top, 4)
                    }
                    .padding(.leading, 20)
                    .padding(.vertical, 20)

                    Spacer(minLength: 12)

                    // Right Product Image
                    ZStack {
                        AsyncImage(url: URL(string: product.imageURL)) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 130, height: 130)
                        .padding(.trailing, 16)
                    }
                }
            }
            .frame(height: 170)
        }
        .buttonStyle(PlainButtonStyle())
        .accessibilityLabel("Featured product: \(product.name)")
    }
}

