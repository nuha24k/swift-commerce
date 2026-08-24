//
//  TestMockAuthRepository.swift
//  e-commerceTests
//

import Foundation
@testable import e_commerce

public final class TestMockAuthRepository: AuthRepositoryProtocol, @unchecked Sendable {
    public var currentUser: User?
    public var loginResult: Result<User, Error>
    public var logoutError: Error?
    
    public init(
        loginResult: Result<User, Error> = .success(User(id: "usr_1", name: "Test User", email: "test@apple.com")),
        currentUser: User? = nil
    ) {
        self.loginResult = loginResult
        self.currentUser = currentUser
    }
    
    public func login(email: String, password: String) async throws -> User {
        let user = try loginResult.get()
        self.currentUser = user
        return user
    }
    
    public func logout() async throws {
        if let error = logoutError { throw error }
        self.currentUser = nil
    }
    
    public func getCurrentUser() async -> User? {
        return currentUser
    }
}
