//
//  Category.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public struct Category: Identifiable, Equatable, Hashable, Codable, Sendable {
    public let id: String
    public let name: String
    public let sfSymbol: String
    public let subtitle: String

    public init(id: String, name: String, sfSymbol: String, subtitle: String) {
        self.id = id
        self.name = name
        self.sfSymbol = sfSymbol
        self.subtitle = subtitle
    }
}
