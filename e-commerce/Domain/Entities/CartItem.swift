//
//  CartItem.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public struct CartItem: Identifiable, Equatable, Hashable, Codable, Sendable {
    public let id: String
    public let product: Product
    public var selectedColor: ProductColor?
    public var selectedStorage: String?
    public var quantity: Int
    
    public init(
        id: String = UUID().uuidString,
        product: Product,
        selectedColor: ProductColor? = nil,
        selectedStorage: String? = nil,
        quantity: Int = 1
    ) {
        self.id = id
        self.product = product
        self.selectedColor = selectedColor
        self.selectedStorage = selectedStorage
        self.quantity = quantity
    }
    
    public var totalPrice: Double {
        product.price * Double(quantity)
    }
    
    public var formattedTotalPrice: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: totalPrice)) ?? "$\(Int(totalPrice))"
    }
}
