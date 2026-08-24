//
//  AuthManager.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation
import Observation

@Observable
@MainActor
public final class AuthManager {
    public static let shared = AuthManager()

    public private(set) var currentUser: User? = nil
    public private(set) var isAuthenticated: Bool = false
    
    private let authRepository: AuthRepositoryProtocol

    public init(authRepository: AuthRepositoryProtocol? = nil) {
        self.authRepository = authRepository ?? DIContainer.shared.authRepository
    }

    public func checkAuthSession() async {
        if let user = await authRepository.getCurrentUser() {
            self.currentUser = user
            self.isAuthenticated = true
        } else {
            self.currentUser = nil
            self.isAuthenticated = false
        }
    }

    public func setLoggedIn(user: User) {
        self.currentUser = user
        self.isAuthenticated = true
    }

    public func logout() async {
        try? await authRepository.logout()
        self.currentUser = nil
        self.isAuthenticated = false
    }
}
