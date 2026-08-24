//
//  ProductDetailViewModelTests.swift
//  e-commerceTests
//

import Testing
import Foundation
@testable import e_commerce

@Suite("ProductDetailViewModel Tests")
@MainActor
struct ProductDetailViewModelTests {

    let sampleProduct = Product(
        id: "p_mac",
        name: "Mac Studio M4 Ultra",
        tagLine: "Empower your studio",
        description: "Unprecedented desktop performance",
        price: 3999.0,
        rating: 5.0,
        categoryId: "mac",
        imageURL: "https://example.com/macstudio.png",
        colors: [.silver],
        storageOptions: ["1TB", "2TB", "4TB"],
        isFeatured: true,
        isNewRelease: true
    )

    @Test("initialization sets default selections")
    func defaultSelection() {
        let viewModel = ProductDetailViewModel(product: sampleProduct)

        #expect(viewModel.selectedColor == .silver)
        #expect(viewModel.selectedStorage == "1TB")
        #expect(viewModel.selectedQuantity == 1)
        #expect(viewModel.totalPrice == 3999.0)
    }

    @Test("totalPrice updates correctly when selectedQuantity changes")
    func quantityPriceCalculation() {
        let viewModel = ProductDetailViewModel(product: sampleProduct)

        viewModel.selectedQuantity = 3

        #expect(viewModel.totalPrice == 11997.0)
        #expect(viewModel.formattedTotalPrice.contains("11,997") || viewModel.formattedTotalPrice.contains("11997"))
    }
}
