//
//  FavoriteManagerTests.swift
//  e-commerceTests
//

import Testing
import Foundation
@testable import e_commerce

@Suite("FavoriteManager Tests")
@MainActor
struct FavoriteManagerTests {

    @Test("toggleFavorite adds and removes product IDs")
    func toggleFavorite() {
        let manager = FavoriteManager.shared
        let testId = "test_favorite_\(UUID().uuidString)"

        #expect(!manager.isFavorite(productId: testId))

        // Act - Add to favorite
        manager.toggleFavorite(productId: testId)
        #expect(manager.isFavorite(productId: testId))

        // Act - Remove from favorite
        manager.toggleFavorite(productId: testId)
        #expect(!manager.isFavorite(productId: testId))
    }
}
