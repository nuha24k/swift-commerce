//
//  CartViewModel.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation
import Observation

@Observable
@MainActor
public final class CartViewModel {
    public private(set) var cartState: ViewState<[CartItem]> = .idle
    private let cartRepository: CartRepositoryProtocol

    public init(cartRepository: CartRepositoryProtocol? = nil) {
        self.cartRepository = cartRepository ?? DIContainer.shared.cartRepository
    }

    public func fetchCart() async {
        cartState = .loading
        do {
            let items = try await cartRepository.getCartItems()
            cartState = .success(items)
        } catch {
            cartState = .failure(error.localizedDescription)
        }
    }

    public func addProduct(_ product: Product, color: ProductColor? = nil, storage: String? = nil) async {
        let item = CartItem(
            product: product,
            selectedColor: color ?? product.colors.first,
            selectedStorage: storage ?? product.storageOptions.first,
            quantity: 1
        )
        do {
            let updatedItems = try await cartRepository.addToCart(item: item)
            cartState = .success(updatedItems)
        } catch {
            cartState = .failure(error.localizedDescription)
        }
    }

    public func updateQuantity(itemId: String, quantity: Int) async {
        do {
            let updatedItems = try await cartRepository.updateQuantity(itemId: itemId, quantity: quantity)
            cartState = .success(updatedItems)
        } catch {
            cartState = .failure(error.localizedDescription)
        }
    }

    public func removeItem(itemId: String) async {
        do {
            let updatedItems = try await cartRepository.removeFromCart(itemId: itemId)
            cartState = .success(updatedItems)
        } catch {
            cartState = .failure(error.localizedDescription)
        }
    }

    public func clearCart() async {
        do {
            try await cartRepository.clearCart()
            cartState = .success([])
        } catch {
            cartState = .failure(error.localizedDescription)
        }
    }

    public var items: [CartItem] {
        return cartState.value ?? []
    }

    public var totalCount: Int {
        return items.reduce(0) { $0 + $1.quantity }
    }

    public var subtotal: Double {
        return items.reduce(0) { $0 + $1.totalPrice }
    }

    public var estimatedTax: Double {
        return subtotal * 0.08
    }

    public var grandTotal: Double {
        return subtotal + estimatedTax
    }

    public var formattedGrandTotal: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        formatter.maximumFractionDigits = 2
        return formatter.string(from: NSNumber(value: grandTotal)) ?? "$\(Int(grandTotal))"
    }
}
