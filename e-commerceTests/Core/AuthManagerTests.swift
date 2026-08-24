//
//  AuthManagerTests.swift
//  e-commerceTests
//

import Testing
import Foundation
@testable import e_commerce

@Suite("AuthManager Tests")
@MainActor
struct AuthManagerTests {

    @Test("checkAuthSession sets authenticated state when user exists")
    func checkAuthSessionWithUser() async {
        let user = User(id: "usr_auth", name: "Tim Cook", email: "tim@apple.com")
        let mockRepository = TestMockAuthRepository(currentUser: user)
        let authManager = AuthManager(authRepository: mockRepository)

        await authManager.checkAuthSession()

        #expect(authManager.isAuthenticated)
        #expect(authManager.currentUser?.email == "tim@apple.com")
    }

    @Test("checkAuthSession sets unauthenticated state when user is nil")
    func checkAuthSessionNilUser() async {
        let mockRepository = TestMockAuthRepository(currentUser: nil)
        let authManager = AuthManager(authRepository: mockRepository)

        await authManager.checkAuthSession()

        #expect(!authManager.isAuthenticated)
        #expect(authManager.currentUser == nil)
    }

    @Test("logout clears currentUser and sets isAuthenticated to false")
    func logoutSuccess() async {
        let user = User(id: "usr_auth", name: "Tim Cook", email: "tim@apple.com")
        let mockRepository = TestMockAuthRepository(currentUser: user)
        let authManager = AuthManager(authRepository: mockRepository)
        authManager.setLoggedIn(user: user)

        #expect(authManager.isAuthenticated)

        await authManager.logout()

        #expect(!authManager.isAuthenticated)
        #expect(authManager.currentUser == nil)
    }
}
