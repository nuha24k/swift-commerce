//
//  CheckoutViewModelTests.swift
//  e-commerceTests
//

import Testing
import Foundation
@testable import e_commerce

@Suite("CheckoutViewModel Tests")
@MainActor
struct CheckoutViewModelTests {

    let sampleProduct = Product(
        id: "p1",
        name: "iPad Air M2",
        tagLine: "Fresh Air",
        description: "M2 Chip",
        price: 599.0,
        rating: 4.8,
        categoryId: "ipad",
        imageURL: "https://example.com/ipad.png",
        colors: [.spaceGray],
        storageOptions: ["128GB"],
        isFeatured: false,
        isNewRelease: true
    )

    @Test("processCheckout creates order successfully when repository succeeds")
    func processCheckoutSuccess() async throws {
        // Arrange
        let cartItem = CartItem(product: sampleProduct, selectedColor: .spaceGray, selectedStorage: "128GB", quantity: 1)
        let mockRepository = MockCartRepository(initialItems: [cartItem])
        let viewModel = CheckoutViewModel(cartRepository: mockRepository)
        viewModel.shippingAddress = "Jl. Sudirman No. 45, Jakarta"

        // Act
        await viewModel.processCheckout(items: [cartItem])

        // Assert
        if case .success(let order) = viewModel.checkoutState {
            #expect(order.shippingAddress == "Jl. Sudirman No. 45, Jakarta")
            #expect(order.items.count == 1)
            #expect(order.status == .paid)
            #expect(order.totalAmount == 599.0)
        } else {
            Issue.record("Expected checkoutState to be success, got \(viewModel.checkoutState)")
        }
    }

    @Test("processCheckout sets failure state when repository throws error")
    func processCheckoutFailure() async throws {
        // Arrange
        let cartItem = CartItem(product: sampleProduct, selectedColor: .spaceGray, selectedStorage: "128GB", quantity: 1)
        let mockRepository = MockCartRepository(initialItems: [cartItem])
        mockRepository.shouldThrowError = NetworkError.serverError("Payment Gateway Error")
        let viewModel = CheckoutViewModel(cartRepository: mockRepository)

        // Act
        await viewModel.processCheckout(items: [cartItem])

        // Assert
        if case .failure(let errorMsg) = viewModel.checkoutState {
            #expect(!errorMsg.isEmpty)
        } else {
            Issue.record("Expected checkoutState failure, got \(viewModel.checkoutState)")
        }
    }
}
