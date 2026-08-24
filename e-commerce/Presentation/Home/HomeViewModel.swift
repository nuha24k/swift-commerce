//
//  HomeViewModel.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation
import Observation

@Observable
@MainActor
public final class HomeViewModel {
    public private(set) var productsState: ViewState<[Product]> = .idle
    public private(set) var categoriesState: ViewState<[Category]> = .idle
    
    public var searchText: String = "" {
        didSet {
            filterProducts()
        }
    }
    
    public var selectedCategoryId: String? = nil {
        didSet {
            filterProducts()
        }
    }
    
    private var allProducts: [Product] = []
    private let productRepository: ProductRepositoryProtocol

    public init(productRepository: ProductRepositoryProtocol? = nil) {
        self.productRepository = productRepository ?? DIContainer.shared.productRepository
    }

    public func loadData() async {
        productsState = .loading
        categoriesState = .loading
        
        do {
            async let categoriesTask = productRepository.fetchCategories()
            async let productsTask = productRepository.fetchProducts()
            
            let (categories, products) = try await (categoriesTask, productsTask)
            
            self.allProducts = products
            self.categoriesState = .success(categories)
            self.filterProducts()
        } catch {
            self.productsState = .failure(error.localizedDescription)
            self.categoriesState = .failure(error.localizedDescription)
        }
    }

    public func selectCategory(_ categoryId: String?) {
        if selectedCategoryId == categoryId {
            selectedCategoryId = nil
        } else {
            selectedCategoryId = categoryId
        }
    }

    private func filterProducts() {
        var filtered = allProducts

        if let categoryId = selectedCategoryId {
            filtered = filtered.filter { $0.categoryId == categoryId }
        }

        if !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            let query = searchText.lowercased()
            filtered = filtered.filter {
                $0.name.lowercased().contains(query) ||
                $0.tagLine.lowercased().contains(query) ||
                $0.description.lowercased().contains(query)
            }
        }

        productsState = .success(filtered)
    }

    public var featuredProduct: Product? {
        return allProducts.first(where: { $0.isFeatured }) ?? allProducts.first
    }
}
