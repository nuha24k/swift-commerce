//
//  HomeView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

public struct HomeView: View {
    @State private var viewModel: HomeViewModel
    
    let onAddToCart: (Product) -> Void

    public init(
        viewModel: HomeViewModel? = nil,
        onAddToCart: @escaping (Product) -> Void
    ) {
        self._viewModel = State(initialValue: viewModel ?? HomeViewModel())
        self.onAddToCart = onAddToCart
    }

    public var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    // Store Subtitle
                    Text("The best way to buy the products you love.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 16)
                        .padding(.top, -8)

                    // Categories Horizontal Scroll
                    if case .success(let categories) = viewModel.categoriesState {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                CategoryBadge(
                                    category: Category(id: "all", name: "All Products", sfSymbol: "square.grid.2x2", subtitle: ""),
                                    isSelected: viewModel.selectedCategoryId == nil
                                ) {
                                    viewModel.selectCategory(nil)
                                }

                                ForEach(categories) { category in
                                    CategoryBadge(
                                        category: category,
                                        isSelected: viewModel.selectedCategoryId == category.id
                                    ) {
                                        viewModel.selectCategory(category.id)
                                    }
                                }
                            }
                            .padding(.horizontal, 16)
                        }
                    }

                    // Featured Hero Banner
                    if viewModel.selectedCategoryId == nil && viewModel.searchText.isEmpty,
                       let featured = viewModel.featuredProduct {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Featured Highlight")
                                .font(.title3.weight(.bold))
                                .padding(.horizontal, 16)

                            NavigationLink(value: featured) {
                                HeroBannerView(product: featured) {}
                            }
                            .buttonStyle(PlainButtonStyle())
                            .padding(.horizontal, 16)
                        }
                    }

                    // Product Grid Section Header
                    HStack {
                        Text(viewModel.selectedCategoryId != nil ? "Filtered Products" : "All Products")
                            .font(.title3.weight(.bold))

                        Spacer()

                        if case .success(let products) = viewModel.productsState {
                            Text("\(products.count) items")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.horizontal, 16)

                    // Product Grid View (Responsive Adaptive Layout)
                    switch viewModel.productsState {
                    case .idle, .loading:
                        ProgressView("Loading Apple products...")
                            .frame(maxWidth: .infinity, minHeight: 200)

                    case .success(let products):
                        if products.isEmpty {
                            ContentUnavailableView(
                                "No Products Found",
                                systemImage: "magnifyingglass",
                                description: Text("Try searching for another Apple product or category.")
                            )
                            .padding(.top, 40)
                        } else {
                            LazyVGrid(
                                columns: [
                                    GridItem(.adaptive(minimum: 160, maximum: 240), spacing: 16)
                                ],
                                spacing: 16
                            ) {
                                ForEach(products) { product in
                                    NavigationLink(value: product) {
                                        ProductCard(product: product) {
                                            onAddToCart(product)
                                        }
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                            .padding(.horizontal, 16)
                        }

                    case .failure(let errorMsg):
                        ContentUnavailableView(
                            "Unable to load products",
                            systemImage: "wifi.exclamationmark",
                            description: Text(errorMsg)
                        )
                    }
                }
                .padding(.vertical, 12)
            }
            .background(Color(uiColor: .systemGroupedBackground).ignoresSafeArea())
            .navigationTitle("Store")
            .navigationBarTitleDisplayMode(.large)
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Search Apple devices..."
            )
            .refreshable {
                await viewModel.loadData()
            }
            .navigationDestination(for: Product.self) { product in
                ProductDetailView(
                    product: product,
                    allProducts: (try? viewModel.productsState.value) ?? [],
                    onAddToCart: { product, color, storage in
                        var cartItem = CartItem(product: product, quantity: 1)
                        cartItem.selectedColor = color
                        cartItem.selectedStorage = storage
                        onAddToCart(product)
                    }
                )
            }
            .task {
                await viewModel.loadData()
            }
        }
    }
}

