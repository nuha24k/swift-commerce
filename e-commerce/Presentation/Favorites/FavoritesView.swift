//
//  FavoritesView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

@MainActor
public struct FavoritesView: View {
    @Bindable private var favoriteManager = FavoriteManager.shared
    @State private var products: [Product] = []
    @State private var isLoading: Bool = false

    let onAddToCart: (Product) -> Void

    public init(onAddToCart: @escaping (Product) -> Void) {
        self.onAddToCart = onAddToCart
    }

    private var favoriteProducts: [Product] {
        products.filter { favoriteManager.isFavorite(productId: $0.id) }
    }

    public var body: some View {
        NavigationStack {
            Group {
                if favoriteProducts.isEmpty {
                    ContentUnavailableView(
                        "No Saved Items",
                        systemImage: "heart",
                        description: Text("Tap the heart icon on any Apple product to save it to your favorites list.")
                    )
                } else {
                    ScrollView {
                        LazyVGrid(
                            columns: [
                                GridItem(.adaptive(minimum: 160, maximum: 240), spacing: 16)
                            ],
                            spacing: 16
                        ) {
                            ForEach(favoriteProducts) { product in
                                NavigationLink(value: product) {
                                    ProductCard(product: product) {
                                        onAddToCart(product)
                                    }
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 16)
                    }
                    .background(Color(uiColor: .systemGroupedBackground).ignoresSafeArea())
                }
            }
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: Product.self) { product in
                ProductDetailView(
                    product: product,
                    allProducts: products,
                    onAddToCart: { product, color, storage in
                        onAddToCart(product)
                    }
                )
            }
            .task {
                await loadProducts()
            }
        }
    }

    private func loadProducts() async {
        isLoading = true
        do {
            self.products = try await DIContainer.shared.productRepository.fetchProducts()
        } catch {
            self.products = AppleProductsData.products
        }
        isLoading = false
    }
}

