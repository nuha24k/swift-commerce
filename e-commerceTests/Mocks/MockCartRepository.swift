//
//  MockCartRepository.swift
//  e-commerceTests
//

import Foundation
@testable import e_commerce

public final class MockCartRepository: CartRepositoryProtocol, @unchecked Sendable {
    public var cartItems: [CartItem] = []
    public var shouldThrowError: Error?
    
    public init(initialItems: [CartItem] = []) {
        self.cartItems = initialItems
    }
    
    public func getCartItems() async throws -> [CartItem] {
        if let error = shouldThrowError { throw error }
        return cartItems
    }
    
    public func addToCart(item: CartItem) async throws -> [CartItem] {
        if let error = shouldThrowError { throw error }
        if let existingIndex = cartItems.firstIndex(where: { $0.id == item.id }) {
            cartItems[existingIndex].quantity += item.quantity
        } else {
            cartItems.append(item)
        }
        return cartItems
    }
    
    public func updateQuantity(itemId: String, quantity: Int) async throws -> [CartItem] {
        if let error = shouldThrowError { throw error }
        if quantity <= 0 {
            cartItems.removeAll { $0.id == itemId }
        } else if let index = cartItems.firstIndex(where: { $0.id == itemId }) {
            cartItems[index].quantity = quantity
        }
        return cartItems
    }
    
    public func removeFromCart(itemId: String) async throws -> [CartItem] {
        if let error = shouldThrowError { throw error }
        cartItems.removeAll { $0.id == itemId }
        return cartItems
    }
    
    public func clearCart() async throws {
        if let error = shouldThrowError { throw error }
        cartItems.removeAll()
    }
    
    public func checkout(items: [CartItem], shippingAddress: String) async throws -> Order {
        if let error = shouldThrowError { throw error }
        let totalAmount = items.reduce(0) { $0 + $1.totalPrice }
        let order = Order(
            id: UUID().uuidString,
            items: items,
            totalAmount: totalAmount,
            shippingAddress: shippingAddress,
            status: .paid,
            createdAt: Date()
        )
        cartItems.removeAll()
        return order
    }
}
