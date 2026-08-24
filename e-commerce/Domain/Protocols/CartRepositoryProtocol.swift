//
//  CartRepositoryProtocol.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public protocol CartRepositoryProtocol: Sendable {
    func getCartItems() async throws -> [CartItem]
    func addToCart(item: CartItem) async throws -> [CartItem]
    func updateQuantity(itemId: String, quantity: Int) async throws -> [CartItem]
    func removeFromCart(itemId: String) async throws -> [CartItem]
    func clearCart() async throws
    func checkout(items: [CartItem], shippingAddress: String) async throws -> Order
}
