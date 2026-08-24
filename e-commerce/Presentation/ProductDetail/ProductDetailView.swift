//
//  ProductDetailView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

public struct ProductDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: ProductDetailViewModel
    @State private var isAddedToBag: Bool = false
    
    let allProducts: [Product]
    let onAddToCart: (Product, ProductColor?, String?) -> Void

    public init(
        product: Product,
        allProducts: [Product] = [],
        onAddToCart: @escaping (Product, ProductColor?, String?) -> Void
    ) {
        self._viewModel = State(initialValue: ProductDetailViewModel(product: product))
        self.allProducts = allProducts
        self.onAddToCart = onAddToCart
    }

    private var relatedProducts: [Product] {
        allProducts.filter { $0.id != viewModel.product.id }
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                // 1. Large Hero Product Image Container Box
                ZStack(alignment: .bottomTrailing) {
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(Color(uiColor: .secondarySystemBackground))
                        .overlay(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .stroke(Color(uiColor: .separator).opacity(0.3), lineWidth: 0.5)
                        )

                    AsyncImage(url: URL(string: viewModel.product.imageURL)) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .padding(24)
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)
                }
                .padding(.horizontal, 16)

                // 2. Title, Subtitle, Price & Rating Section
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        if viewModel.product.isNewRelease {
                            Text("NEW RELEASE")
                                .font(.caption2.weight(.bold))
                                .tracking(0.8)
                                .foregroundColor(AppleTheme.appleBlue)
                        }

                        Text(viewModel.product.name)
                            .font(.title2.weight(.bold))
                            .foregroundColor(.primary)

                        Text(viewModel.product.tagLine)
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        HStack(alignment: .firstTextBaseline) {
                            Text(viewModel.product.formattedPrice)
                                .font(.title3.weight(.bold))
                                .monospacedDigit()
                                .foregroundColor(.primary)

                            Spacer()

                            HStack(spacing: 4) {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                                    .font(.caption)
                                Text(String(format: "%.1f", viewModel.product.rating))
                                    .font(.subheadline.weight(.semibold))
                                Text("(\(viewModel.product.reviewCount))")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.top, 4)
                    }

                    Divider()

                    // 3. Finish / Color Picker Options
                    if !viewModel.product.colors.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Text("Finish:")
                                    .font(.subheadline.weight(.semibold))
                                Text(viewModel.selectedColor?.name ?? "")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }

                            HStack(spacing: 16) {
                                ForEach(viewModel.product.colors) { color in
                                    Button(action: {
                                        AppleTheme.haptic(.light)
                                        withAnimation(.spring(response: 0.25, dampingFraction: 0.7)) {
                                            viewModel.selectedColor = color
                                        }
                                    }) {
                                        ZStack {
                                            Circle()
                                                .fill(AppleTheme.hexColor(color.hexCode))
                                                .frame(width: 34, height: 34)

                                            if viewModel.selectedColor == color {
                                                Circle()
                                                    .stroke(AppleTheme.appleBlue, lineWidth: 2.5)
                                                    .frame(width: 42, height: 42)
                                            }
                                        }
                                        .frame(width: 44, height: 44)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                    .accessibilityLabel("\(color.name) color finish")
                                }
                            }
                        }

                        Divider()
                    }

                    // 4. Storage Capacity Segmented Picker Options
                    if !viewModel.product.storageOptions.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Storage Capacity")
                                .font(.subheadline.weight(.semibold))

                            HStack(spacing: 12) {
                                ForEach(viewModel.product.storageOptions, id: \.self) { storage in
                                    Button(action: {
                                        AppleTheme.haptic(.light)
                                        withAnimation(.spring(response: 0.25, dampingFraction: 0.7)) {
                                            viewModel.selectedStorage = storage
                                        }
                                    }) {
                                        Text(storage)
                                            .font(.subheadline.weight(.medium))
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 10)
                                            .background(
                                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                    .fill(viewModel.selectedStorage == storage ? AppleTheme.appleBlue : Color(uiColor: .secondarySystemBackground))
                                            )
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                    .stroke(viewModel.selectedStorage == storage ? Color.clear : Color(uiColor: .separator).opacity(0.3), lineWidth: 0.5)
                                            )
                                            .foregroundColor(viewModel.selectedStorage == storage ? .white : .primary)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                        }

                        Divider()
                    }

                    // 5. Overview & Description
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Overview")
                            .font(.headline)
                        Text(viewModel.product.description)
                            .font(.body)
                            .foregroundColor(.secondary)
                            .lineSpacing(5)
                    }

                    // 6. Key Highlights / Specifications
                    if !viewModel.product.features.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Key Highlights")
                                .font(.headline)

                            ForEach(viewModel.product.features, id: \.self) { feature in
                                HStack(alignment: .top, spacing: 10) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(AppleTheme.appleBlue)
                                        .font(.subheadline)
                                    Text(feature)
                                        .font(.subheadline)
                                        .foregroundColor(.primary)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)

                // 7. "You May Also Like" Horizontal Scroll Section (DESIGN.md section 5.4 point 7)
                if !relatedProducts.isEmpty {
                    VStack(alignment: .leading, spacing: 14) {
                        Divider()
                            .padding(.horizontal, 16)

                        Text("You May Also Like")
                            .font(.title3.weight(.bold))
                            .padding(.horizontal, 16)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(relatedProducts.prefix(6)) { item in
                                    NavigationLink(value: item) {
                                        ProductCard(product: item) {
                                            onAddToCart(item, nil, nil)
                                        }
                                        .frame(width: 190)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                            .padding(.horizontal, 16)
                        }
                    }
                    .padding(.top, 8)
                }
            }
            .padding(.vertical, 16)
            .padding(.bottom, 90)
        }
        .background(Color(uiColor: .systemBackground).ignoresSafeArea())
        .navigationTitle(viewModel.product.name)
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            VStack(spacing: 0) {
                Divider()
                HStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Total Price")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(viewModel.formattedTotalPrice)
                            .font(.title3.weight(.bold))
                            .monospacedDigit()
                            .foregroundColor(.primary)
                    }

                    Spacer()

                    Button(action: {
                        AppleTheme.haptic(.medium)
                        onAddToCart(viewModel.product, viewModel.selectedColor, viewModel.selectedStorage)
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                            isAddedToBag = true
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            withAnimation {
                                isAddedToBag = false
                            }
                        }
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: isAddedToBag ? "checkmark" : "bag.fill.badge.plus")
                            Text(isAddedToBag ? "Added to Bag" : "Add to Bag")
                                .fontWeight(.bold)
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(
                            Capsule()
                                .fill(isAddedToBag ? Color.green : AppleTheme.appleBlue)
                        )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(.ultraThinMaterial)
            }
        }
    }
}

