//
//  SupabaseProductRepository.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public final class SupabaseProductRepository: ProductRepositoryProtocol, Sendable {
    private let supabaseService: SupabaseService
    
    public init(supabaseService: SupabaseService = .shared) {
        self.supabaseService = supabaseService
    }
    
    public func fetchProducts() async throws -> [Product] {
        let isConfigured = await SupabaseConfig.shared.isConfigured
        guard isConfigured else {
            return AppleProductsData.products
        }
        
        do {
            let dtos: [ProductDTO] = try await supabaseService.fetch(table: "products")
            return dtos.map { $0.toDomain() }
        } catch {
            print("[SupabaseProductRepository] Fetch failed, falling back to local seed: \(error.localizedDescription)")
            return AppleProductsData.products
        }
    }
    
    public func fetchProductById(id: String) async throws -> Product {
        let isConfigured = await SupabaseConfig.shared.isConfigured
        guard isConfigured else {
            if let found = AppleProductsData.products.first(where: { $0.id == id }) {
                return found
            }
            throw NetworkError.noData
        }
        
        do {
            let dtos: [ProductDTO] = try await supabaseService.fetch(
                table: "products",
                queryItems: [URLQueryItem(name: "id", value: "eq.\(id)")]
            )
            if let first = dtos.first {
                return first.toDomain()
            }
            throw NetworkError.noData
        } catch {
            if let found = AppleProductsData.products.first(where: { $0.id == id }) {
                return found
            }
            throw error
        }
    }
    
    public func fetchCategories() async throws -> [Category] {
        let isConfigured = await SupabaseConfig.shared.isConfigured
        guard isConfigured else {
            return AppleProductsData.categories
        }
        
        do {
            let dtos: [CategoryDTO] = try await supabaseService.fetch(table: "categories")
            return dtos.map { $0.toDomain() }
        } catch {
            print("[SupabaseProductRepository] Fetch categories failed, using seed: \(error)")
            return AppleProductsData.categories
        }
    }
    
    public func fetchFeaturedProducts() async throws -> [Product] {
        let allProducts = try await fetchProducts()
        return allProducts.filter { $0.isFeatured }
    }
    
    public func searchProducts(query: String) async throws -> [Product] {
        let allProducts = try await fetchProducts()
        if query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return allProducts
        }
        let lower = query.lowercased()
        return allProducts.filter {
            $0.name.lowercased().contains(lower) ||
            $0.tagLine.lowercased().contains(lower) ||
            $0.description.lowercased().contains(lower)
        }
    }
}
