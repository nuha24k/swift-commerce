//
//  Order.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public struct Order: Identifiable, Equatable, Hashable, Codable, Sendable {
    public let id: String
    public let items: [CartItem]
    public let totalAmount: Double
    public let createdAt: Date
    public let shippingAddress: String
    public let status: OrderStatus
    
    public init(
        id: String = UUID().uuidString,
        items: [CartItem],
        totalAmount: Double,
        createdAt: Date = Date(),
        shippingAddress: String,
        status: OrderStatus = .processing
    ) {
        self.id = id
        self.items = items
        self.totalAmount = totalAmount
        self.createdAt = createdAt
        self.shippingAddress = shippingAddress
        self.status = status
    }
}

public enum OrderStatus: String, Codable, Sendable {
    case processing = "Processing"
    case shipped = "Shipped"
    case delivered = "Delivered"
    case cancelled = "Cancelled"
}
