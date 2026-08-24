//
//  ProductDTO.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public struct ProductDTO: Codable, Sendable {
    public let id: String
    public let name: String
    public let tagLine: String?
    public let categoryId: String
    public let price: Double
    public let rating: Double?
    public let reviewCount: Int?
    public let imageUrl: String
    public let description: String
    public let features: [String]?
    public let colors: [ProductColorDTO]?
    public let storageOptions: [String]?
    public let isFeatured: Bool?
    public let isNewRelease: Bool?
    public let inStock: Bool?

    public func toDomain() -> Product {
        return Product(
            id: id,
            name: name,
            tagLine: tagLine ?? "",
            categoryId: categoryId,
            price: price,
            rating: rating ?? 4.9,
            reviewCount: reviewCount ?? 100,
            imageURL: imageUrl,
            description: description,
            features: features ?? [],
            colors: colors?.map { $0.toDomain() } ?? [],
            storageOptions: storageOptions ?? [],
            isFeatured: isFeatured ?? false,
            isNewRelease: isNewRelease ?? false,
            inStock: inStock ?? true
        )
    }
}

public struct ProductColorDTO: Codable, Sendable {
    public let name: String
    public let hexCode: String

    public func toDomain() -> ProductColor {
        ProductColor(name: name, hexCode: hexCode)
    }
}

public struct CategoryDTO: Codable, Sendable {
    public let id: String
    public let name: String
    public let sfSymbol: String?
    public let subtitle: String?

    public func toDomain() -> Category {
        Category(
            id: id,
            name: name,
            sfSymbol: sfSymbol ?? "tag",
            subtitle: subtitle ?? ""
        )
    }
}
