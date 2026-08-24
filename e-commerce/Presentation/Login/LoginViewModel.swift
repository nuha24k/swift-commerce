//
//  LoginViewModel.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation
import Observation

@Observable
@MainActor
public final class LoginViewModel {
    public var email: String = ""
    public var password: String = ""
    public var isPasswordSecured: Bool = true
    public private(set) var loginState: ViewState<User> = .idle

    private let authRepository: AuthRepositoryProtocol
    private let authManager: AuthManager

    public init(
        authRepository: AuthRepositoryProtocol? = nil,
        authManager: AuthManager? = nil
    ) {
        self.authRepository = authRepository ?? DIContainer.shared.authRepository
        self.authManager = authManager ?? AuthManager.shared
    }

    public func login() async {
        loginState = .loading
        do {
            let user = try await authRepository.login(email: email, password: password)
            loginState = .success(user)
            authManager.setLoggedIn(user: user)
        } catch {
            loginState = .failure(error.localizedDescription)
        }
    }

    public func fillDemoCredentials() {
        self.email = "sofwan@apple.com"
        self.password = "apple123"
    }

    public var isFormValid: Bool {
        !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && password.count >= 4
    }
}
