//
//  ProductDetailViewModel.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation
import Observation

@Observable
@MainActor
public final class ProductDetailViewModel {
    public let product: Product
    public var selectedColor: ProductColor?
    public var selectedStorage: String?
    public var selectedQuantity: Int = 1
    
    public init(product: Product) {
        self.product = product
        self.selectedColor = product.colors.first
        self.selectedStorage = product.storageOptions.first
    }
    
    public var totalPrice: Double {
        return product.price * Double(selectedQuantity)
    }
    
    public var formattedTotalPrice: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: totalPrice)) ?? "$\(Int(totalPrice))"
    }
}
