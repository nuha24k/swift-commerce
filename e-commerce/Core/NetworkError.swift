//
//  NetworkError.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

public enum NetworkError: LocalizedError, Sendable, Equatable {
    case invalidURL
    case invalidResponse(statusCode: Int)
    case noData
    case decodingError(String)
    case serverError(String)
    case unconfiguredSupabase
    case unknown(String)

    public var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "URL request tidak valid."
        case .invalidResponse(let statusCode):
            return "Respon server gagal dengan status code \(statusCode)."
        case .noData:
            return "Tidak ada data yang diterima dari server."
        case .decodingError(let detail):
            return "Gagal mengurai data: \(detail)"
        case .serverError(let message):
            return "Kesalahan Supabase: \(message)"
        case .unconfiguredSupabase:
            return "Supabase URL atau Anon Key belum dikonfigurasi. Menggunakan mode Demo Local."
        case .unknown(let message):
            return message
        }
    }
}
