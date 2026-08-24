//
//  MockProductRepository.swift
//  e-commerceTests
//

import Foundation
@testable import e_commerce

public final class MockProductRepository: ProductRepositoryProtocol, @unchecked Sendable {
    public var fetchProductsResult: Result<[Product], Error>
    public var fetchCategoriesResult: Result<[Category], Error>
    public var fetchProductByIdResult: Result<Product, Error>?
    
    public init(
        fetchProductsResult: Result<[Product], Error> = .success([]),
        fetchCategoriesResult: Result<[Category], Error> = .success([])
    ) {
        self.fetchProductsResult = fetchProductsResult
        self.fetchCategoriesResult = fetchCategoriesResult
    }
    
    public func fetchProducts() async throws -> [Product] {
        try fetchProductsResult.get()
    }
    
    public func fetchProductById(id: String) async throws -> Product {
        if let result = fetchProductByIdResult {
            return try result.get()
        }
        let products = try fetchProductsResult.get()
        if let product = products.first(where: { $0.id == id }) {
            return product
        }
        throw NetworkError.notFound
    }
    
    public func fetchCategories() async throws -> [Category] {
        try fetchCategoriesResult.get()
    }
    
    public func fetchFeaturedProducts() async throws -> [Product] {
        let products = try fetchProductsResult.get()
        return products.filter { $0.isFeatured }
    }
    
    public func searchProducts(query: String) async throws -> [Product] {
        let products = try fetchProductsResult.get()
        return products.filter { $0.name.lowercased().contains(query.lowercased()) }
    }
}
