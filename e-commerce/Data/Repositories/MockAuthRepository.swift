//
//  MockAuthRepository.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public final class MockAuthRepository: AuthRepositoryProtocol, Sendable {
    private let userDefaultsKey = "logged_in_user_data"
    
    public init() {}
    
    public func login(email: String, password: String) async throws -> User {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 800_000_000)
        
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedEmail.isEmpty else {
            throw NetworkError.unknown("Email tidak boleh kosong.")
        }
        
        guard password.count >= 4 else {
            throw NetworkError.unknown("Password minimal 4 karakter.")
        }
        
        // Dummy name generation based on email prefix
        let namePrefix = trimmedEmail.components(separatedBy: "@").first ?? "Sofwan Nuha Al Faruq"
        let formattedName = namePrefix.replacingOccurrences(of: ".", with: " ")
            .replacingOccurrences(of: "_", with: " ")
            .capitalized
        
        let user = User(
            id: "user-apple-001",
            name: formattedName.isEmpty ? "Sofwan Nuha Al Faruq" : formattedName,
            email: trimmedEmail,
            avatarURL: "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400&auto=format&fit=crop",
            memberSince: "2026"
        )
        
        saveUser(user)
        return user
    }
    
    public func logout() async throws {
        try await Task.sleep(nanoseconds: 300_000_000)
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
    
    public func getCurrentUser() async -> User? {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey) else {
            return nil
        }
        return try? JSONDecoder().decode(User.self, from: data)
    }
    
    private func saveUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
}
