//
//  FavoriteManager.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation
import Observation

@Observable
@MainActor
public final class FavoriteManager {
    public static let shared = FavoriteManager()

    public private(set) var favoriteIds: Set<String> = []

    private init() {
        if let saved = UserDefaults.standard.array(forKey: "favorite_product_ids") as? [String] {
            self.favoriteIds = Set(saved)
        }
    }

    public func isFavorite(productId: String) -> Bool {
        favoriteIds.contains(productId)
    }

    public func toggleFavorite(productId: String) {
        if favoriteIds.contains(productId) {
            favoriteIds.remove(productId)
        } else {
            favoriteIds.insert(productId)
        }
        UserDefaults.standard.set(Array(favoriteIds), forKey: "favorite_product_ids")
    }
}
