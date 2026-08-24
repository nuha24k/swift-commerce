//
//  SupabaseCartRepository.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public final class SupabaseCartRepository: CartRepositoryProtocol, Sendable {
    private let storageLock = NSLock()
    private var inMemoryItems: [CartItem] = []
    
    public init() {}
    
    public func getCartItems() async throws -> [CartItem] {
        storageLock.lock()
        defer { storageLock.unlock() }
        return inMemoryItems
    }
    
    public func addToCart(item: CartItem) async throws -> [CartItem] {
        storageLock.lock()
        defer { storageLock.unlock() }
        
        if let index = inMemoryItems.firstIndex(where: {
            $0.product.id == item.product.id &&
            $0.selectedColor?.name == item.selectedColor?.name &&
            $0.selectedStorage == item.selectedStorage
        }) {
            inMemoryItems[index].quantity += item.quantity
        } else {
            inMemoryItems.append(item)
        }
        
        return inMemoryItems
    }
    
    public func updateQuantity(itemId: String, quantity: Int) async throws -> [CartItem] {
        storageLock.lock()
        defer { storageLock.unlock() }
        
        if quantity <= 0 {
            inMemoryItems.removeAll { $0.id == itemId }
        } else if let index = inMemoryItems.firstIndex(where: { $0.id == itemId }) {
            inMemoryItems[index].quantity = quantity
        }
        
        return inMemoryItems
    }
    
    public func removeFromCart(itemId: String) async throws -> [CartItem] {
        storageLock.lock()
        defer { storageLock.unlock() }
        
        inMemoryItems.removeAll { $0.id == itemId }
        return inMemoryItems
    }
    
    public func clearCart() async throws {
        storageLock.lock()
        defer { storageLock.unlock() }
        
        inMemoryItems.removeAll()
    }
    
    public func checkout(items: [CartItem], shippingAddress: String) async throws -> Order {
        let total = items.reduce(0) { $0 + $1.totalPrice }
        let order = Order(
            items: items,
            totalAmount: total,
            shippingAddress: shippingAddress,
            status: .processing
        )
        try await clearCart()
        return order
    }
}
