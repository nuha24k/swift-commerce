//
//  LoginViewModelTests.swift
//  e-commerceTests
//

import Testing
import Foundation
@testable import e_commerce

@Suite("LoginViewModel Tests")
@MainActor
struct LoginViewModelTests {

    @Test("isFormValid returns false for empty or short credentials")
    func formValidation() {
        let viewModel = LoginViewModel(authRepository: TestMockAuthRepository())
        
        viewModel.email = ""
        viewModel.password = "123"
        #expect(!viewModel.isFormValid)

        viewModel.email = "test@example.com"
        viewModel.password = "123"
        #expect(!viewModel.isFormValid)

        viewModel.email = "test@example.com"
        viewModel.password = "1234"
        #expect(viewModel.isFormValid)
    }

    @Test("fillDemoCredentials sets default email and password")
    func fillDemoCredentials() {
        let viewModel = LoginViewModel(authRepository: TestMockAuthRepository())
        
        viewModel.fillDemoCredentials()

        #expect(viewModel.email == "sofwan@apple.com")
        #expect(viewModel.password == "apple123")
        #expect(viewModel.isFormValid)
    }

    @Test("login sets state to success and updates AuthManager when repository succeeds")
    func loginSuccess() async throws {
        // Arrange
        let expectedUser = User(id: "usr_99", name: "Sofwan Nuha", email: "sofwan@apple.com")
        let mockRepository = TestMockAuthRepository(loginResult: .success(expectedUser))
        let mockAuthManager = AuthManager(authRepository: mockRepository)
        let viewModel = LoginViewModel(authRepository: mockRepository, authManager: mockAuthManager)

        viewModel.email = "sofwan@apple.com"
        viewModel.password = "apple123"

        // Act
        await viewModel.login()

        // Assert
        if case .success(let user) = viewModel.loginState {
            #expect(user.id == "usr_99")
            #expect(mockAuthManager.isAuthenticated)
            #expect(mockAuthManager.currentUser?.id == "usr_99")
        } else {
            Issue.record("Expected loginState to be success, got \(viewModel.loginState)")
        }
    }

    @Test("login sets failure state when repository throws error")
    func loginFailure() async throws {
        // Arrange
        let mockRepository = TestMockAuthRepository(loginResult: .failure(NetworkError.invalidCredentials))
        let mockAuthManager = AuthManager(authRepository: mockRepository)
        let viewModel = LoginViewModel(authRepository: mockRepository, authManager: mockAuthManager)

        viewModel.email = "wrong@apple.com"
        viewModel.password = "wrongpass"

        // Act
        await viewModel.login()

        // Assert
        if case .failure(let errorMsg) = viewModel.loginState {
            #expect(!errorMsg.isEmpty)
            #expect(!mockAuthManager.isAuthenticated)
        } else {
            Issue.record("Expected loginState failure, got \(viewModel.loginState)")
        }
    }
}
