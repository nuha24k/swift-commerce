//
//  SupabaseService.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public final class SupabaseService: Sendable {
    public static let shared = SupabaseService()

    private init() {}

    public func fetch<T: Decodable>(table: String, queryItems: [URLQueryItem] = []) async throws -> T {
        let config = await SupabaseConfig.shared
        guard config.isConfigured else {
            throw NetworkError.unconfiguredSupabase
        }

        var urlComponents = URLComponents(string: "\(config.restEndpoint)/\(table)")
        if !queryItems.isEmpty {
            urlComponents?.queryItems = queryItems
        }

        guard let url = urlComponents?.url else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.addValue(config.supabaseAnonKey, forHTTPHeaderField: "apikey")
        request.addValue("Bearer \(config.supabaseAnonKey)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse(statusCode: 0)
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorMsg = String(data: data, encoding: .utf8) {
                throw NetworkError.serverError(errorMsg)
            }
            throw NetworkError.invalidResponse(statusCode: httpResponse.statusCode)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(T.self, from: data)
    }

    public func insert<T: Encodable, R: Decodable>(table: String, body: T) async throws -> R {
        let config = await SupabaseConfig.shared
        guard config.isConfigured else {
            throw NetworkError.unconfiguredSupabase
        }

        guard let url = URL(string: "\(config.restEndpoint)/\(table)") else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue(config.supabaseAnonKey, forHTTPHeaderField: "apikey")
        request.addValue("Bearer \(config.supabaseAnonKey)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("return=representation", forHTTPHeaderField: "Prefer")

        let encoder = JSONEncoder()
        encoder.keyEncodingStrategy = .convertToSnakeCase
        request.httpBody = try encoder.encode(body)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse(statusCode: 0)
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorMsg = String(data: data, encoding: .utf8) {
                throw NetworkError.serverError(errorMsg)
            }
            throw NetworkError.invalidResponse(statusCode: httpResponse.statusCode)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(R.self, from: data)
    }
}
