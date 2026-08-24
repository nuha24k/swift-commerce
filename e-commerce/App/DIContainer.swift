//
//  DIContainer.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

/// Thread-safe Dependency Injection Container for repository protocols.
public final class DIContainer: Sendable {
    public static let shared = DIContainer()

    public let productRepository: ProductRepositoryProtocol
    public let cartRepository: CartRepositoryProtocol
    public let authRepository: AuthRepositoryProtocol

    public init(
        productRepository: ProductRepositoryProtocol = SupabaseProductRepository(),
        cartRepository: CartRepositoryProtocol = SupabaseCartRepository(),
        authRepository: AuthRepositoryProtocol = MockAuthRepository()
    ) {
        self.productRepository = productRepository
        self.cartRepository = cartRepository
        self.authRepository = authRepository
    }
}
