//
//  CartViewModelTests.swift
//  e-commerceTests
//

import Testing
import Foundation
@testable import e_commerce

@Suite("CartViewModel Tests")
@MainActor
struct CartViewModelTests {

    let sampleProduct = Product(
        id: "p1",
        name: "iPhone 16 Pro",
        tagLine: "Apple Intelligence",
        description: "Titanium",
        price: 1000.0,
        rating: 5.0,
        categoryId: "iphone",
        imageURL: "https://example.com/img.png",
        colors: [.naturalTitanium],
        storageOptions: ["256GB"],
        isFeatured: true,
        isNewRelease: true
    )

    @Test("fetchCart loads items into cartState")
    func fetchCartSuccess() async throws {
        // Arrange
        let initialItem = CartItem(product: sampleProduct, selectedColor: .naturalTitanium, selectedStorage: "256GB", quantity: 2)
        let mockRepository = MockCartRepository(initialItems: [initialItem])
        let viewModel = CartViewModel(cartRepository: mockRepository)

        // Act
        await viewModel.fetchCart()

        // Assert
        #expect(viewModel.items.count == 1)
        #expect(viewModel.totalCount == 2)
        #expect(viewModel.subtotal == 2000.0)
        #expect(viewModel.estimatedTax == 160.0)
        #expect(viewModel.grandTotal == 2160.0)
    }

    @Test("addProduct inserts new item into cart")
    func addProductSuccess() async throws {
        // Arrange
        let mockRepository = MockCartRepository()
        let viewModel = CartViewModel(cartRepository: mockRepository)

        // Act
        await viewModel.addProduct(sampleProduct, color: .naturalTitanium, storage: "256GB")

        // Assert
        #expect(viewModel.items.count == 1)
        #expect(viewModel.items.first?.product.id == "p1")
        #expect(viewModel.totalCount == 1)
    }

    @Test("updateQuantity modifies item quantity")
    func updateQuantitySuccess() async throws {
        // Arrange
        let initialItem = CartItem(product: sampleProduct, selectedColor: .naturalTitanium, selectedStorage: "256GB", quantity: 1)
        let mockRepository = MockCartRepository(initialItems: [initialItem])
        let viewModel = CartViewModel(cartRepository: mockRepository)

        // Act
        await viewModel.updateQuantity(itemId: initialItem.id, quantity: 3)

        // Assert
        #expect(viewModel.totalCount == 3)
        #expect(viewModel.subtotal == 3000.0)
    }

    @Test("removeItem removes item from cart")
    func removeItemSuccess() async throws {
        // Arrange
        let initialItem = CartItem(product: sampleProduct, selectedColor: .naturalTitanium, selectedStorage: "256GB", quantity: 1)
        let mockRepository = MockCartRepository(initialItems: [initialItem])
        let viewModel = CartViewModel(cartRepository: mockRepository)

        // Act
        await viewModel.removeItem(itemId: initialItem.id)

        // Assert
        #expect(viewModel.items.isEmpty)
        #expect(viewModel.totalCount == 0)
    }

    @Test("clearCart empties all items")
    func clearCartSuccess() async throws {
        // Arrange
        let initialItem = CartItem(product: sampleProduct, selectedColor: .naturalTitanium, selectedStorage: "256GB", quantity: 5)
        let mockRepository = MockCartRepository(initialItems: [initialItem])
        let viewModel = CartViewModel(cartRepository: mockRepository)

        // Act
        await viewModel.clearCart()

        // Assert
        #expect(viewModel.items.isEmpty)
        #expect(viewModel.subtotal == 0.0)
    }
}
