//
//  AuthRepositoryProtocol.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public protocol AuthRepositoryProtocol: Sendable {
    func login(email: String, password: String) async throws -> User
    func logout() async throws
    func getCurrentUser() async -> User?
}
