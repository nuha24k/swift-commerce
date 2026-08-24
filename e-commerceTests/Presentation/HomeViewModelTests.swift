//
//  HomeViewModelTests.swift
//  e-commerceTests
//

import Testing
import Foundation
@testable import e_commerce

@Suite("HomeViewModel Tests")
@MainActor
struct HomeViewModelTests {

    let mockProducts: [Product] = [
        Product(
            id: "1",
            name: "iPhone 16 Pro",
            tagLine: "Built for Apple Intelligence",
            description: "Titanium design",
            price: 999.0,
            rating: 4.9,
            categoryId: "iphone",
            imageURL: "https://example.com/iphone.png",
            colors: [.naturalTitanium, .blackTitanium],
            storageOptions: ["128GB", "256GB"],
            isFeatured: true,
            isNewRelease: true
        ),
        Product(
            id: "2",
            name: "MacBook Pro M4",
            tagLine: "Mind-blowing performance",
            description: "Liquid Retina XDR display",
            price: 1599.0,
            rating: 4.95,
            categoryId: "mac",
            imageURL: "https://example.com/macbook.png",
            colors: [.spaceGray, .silver],
            storageOptions: ["512GB", "1TB"],
            isFeatured: false,
            isNewRelease: true
        )
    ]
    
    let mockCategories: [Category] = [
        Category(id: "iphone", name: "iPhone", iconName: "iphone", productCount: 1),
        Category(id: "mac", name: "Mac", iconName: "macbook", productCount: 1)
    ]

    @Test("loadData sets state to success when repository succeeds")
    func loadDataSuccess() async throws {
        // Arrange
        let mockRepository = MockProductRepository(
            fetchProductsResult: .success(mockProducts),
            fetchCategoriesResult: .success(mockCategories)
        )
        let viewModel = HomeViewModel(productRepository: mockRepository)

        // Act
        await viewModel.loadData()

        // Assert
        if case .success(let products) = viewModel.productsState {
            #expect(products.count == 2)
            #expect(products.first?.name == "iPhone 16 Pro")
        } else {
            Issue.record("Expected productsState to be success, got \(viewModel.productsState)")
        }

        if case .success(let categories) = viewModel.categoriesState {
            #expect(categories.count == 2)
        } else {
            Issue.record("Expected categoriesState to be success, got \(viewModel.categoriesState)")
        }
        
        #expect(viewModel.featuredProduct?.id == "1")
    }

    @Test("loadData sets state to failure when repository throws error")
    func loadDataFailure() async throws {
        // Arrange
        let mockRepository = MockProductRepository(
            fetchProductsResult: .failure(NetworkError.serverError("Network Timeout")),
            fetchCategoriesResult: .failure(NetworkError.serverError("Network Timeout"))
        )
        let viewModel = HomeViewModel(productRepository: mockRepository)

        // Act
        await viewModel.loadData()

        // Assert
        if case .failure(let errorMsg) = viewModel.productsState {
            #expect(!errorMsg.isEmpty)
        } else {
            Issue.record("Expected productsState failure, got \(viewModel.productsState)")
        }
    }

    @Test("selectCategory filters products correctly")
    func categoryFiltering() async throws {
        // Arrange
        let mockRepository = MockProductRepository(
            fetchProductsResult: .success(mockProducts),
            fetchCategoriesResult: .success(mockCategories)
        )
        let viewModel = HomeViewModel(productRepository: mockRepository)
        await viewModel.loadData()

        // Act - Select iPhone category
        viewModel.selectCategory("iphone")

        // Assert
        if case .success(let filtered) = viewModel.productsState {
            #expect(filtered.count == 1)
            #expect(filtered.first?.id == "1")
        }

        // Act - Deselect iPhone category (toggle off)
        viewModel.selectCategory("iphone")

        // Assert - Back to all products
        if case .success(let all) = viewModel.productsState {
            #expect(all.count == 2)
        }
    }

    @Test("searchText filters products by query")
    func searchFiltering() async throws {
        // Arrange
        let mockRepository = MockProductRepository(
            fetchProductsResult: .success(mockProducts),
            fetchCategoriesResult: .success(mockCategories)
        )
        let viewModel = HomeViewModel(productRepository: mockRepository)
        await viewModel.loadData()

        // Act
        viewModel.searchText = "macbook"

        // Assert
        if case .success(let filtered) = viewModel.productsState {
            #expect(filtered.count == 1)
            #expect(filtered.first?.name == "MacBook Pro M4")
        }
    }
}
