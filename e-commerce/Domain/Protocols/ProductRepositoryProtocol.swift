//
//  ProductRepositoryProtocol.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public protocol ProductRepositoryProtocol: Sendable {
    func fetchProducts() async throws -> [Product]
    func fetchProductById(id: String) async throws -> Product
    func fetchCategories() async throws -> [Category]
    func fetchFeaturedProducts() async throws -> [Product]
    func searchProducts(query: String) async throws -> [Product]
}
