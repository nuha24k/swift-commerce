//
//  Product.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public struct Product: Identifiable, Equatable, Hashable, Codable, Sendable {
    public let id: String
    public let name: String
    public let tagLine: String
    public let categoryId: String
    public let price: Double
    public let rating: Double
    public let reviewCount: Int
    public let imageURL: String
    public let description: String
    public let features: [String]
    public let colors: [ProductColor]
    public let storageOptions: [String]
    public let isFeatured: Bool
    public let isNewRelease: Bool
    public let inStock: Bool

    public init(
        id: String,
        name: String,
        tagLine: String,
        categoryId: String,
        price: Double,
        rating: Double = 4.9,
        reviewCount: Int = 128,
        imageURL: String,
        description: String,
        features: [String] = [],
        colors: [ProductColor] = [],
        storageOptions: [String] = [],
        isFeatured: Bool = false,
        isNewRelease: Bool = false,
        inStock: Bool = true
    ) {
        self.id = id
        self.name = name
        self.tagLine = tagLine
        self.categoryId = categoryId
        self.price = price
        self.rating = rating
        self.reviewCount = reviewCount
        self.imageURL = imageURL
        self.description = description
        self.features = features
        self.colors = colors
        self.storageOptions = storageOptions
        self.isFeatured = isFeatured
        self.isNewRelease = isNewRelease
        self.inStock = inStock
    }

    public var formattedPrice: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: price)) ?? "$\(Int(price))"
    }
}

public struct ProductColor: Identifiable, Equatable, Hashable, Codable, Sendable {
    public var id: String { name }
    public let name: String
    public let hexCode: String
    
    public init(name: String, hexCode: String) {
        self.name = name
        self.hexCode = hexCode
    }
}
