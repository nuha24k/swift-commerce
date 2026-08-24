//
//  User.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public struct User: Identifiable, Equatable, Hashable, Codable, Sendable {
    public let id: String
    public let name: String
    public let email: String
    public let avatarURL: String?
    public let memberSince: String
    
    public init(
        id: String = UUID().uuidString,
        name: String,
        email: String,
        avatarURL: String? = nil,
        memberSince: String = "2026"
    ) {
        self.id = id
        self.name = name
        self.email = email
        self.avatarURL = avatarURL
        self.memberSince = memberSince
    }
}
