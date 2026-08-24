//
//  SupabaseConfig.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation
import Observation

@Observable
@MainActor
public final class SupabaseConfig {
    public static let shared = SupabaseConfig()

    public var supabaseURL: String {
        didSet {
            UserDefaults.standard.set(supabaseURL, forKey: "supabase_url")
        }
    }
    
    public var supabaseAnonKey: String {
        didSet {
            UserDefaults.standard.set(supabaseAnonKey, forKey: "supabase_anon_key")
        }
    }
    
    public var useMockDataIfUnconfigured: Bool {
        didSet {
            UserDefaults.standard.set(useMockDataIfUnconfigured, forKey: "use_mock_data")
        }
    }

    private init() {
        let savedURL = UserDefaults.standard.string(forKey: "supabase_url") ?? ""
        let savedKey = UserDefaults.standard.string(forKey: "supabase_anon_key") ?? ""
        
        self.supabaseURL = savedURL.isEmpty ? SupabaseEnv.urlString : savedURL
        self.supabaseAnonKey = savedKey.isEmpty ? SupabaseEnv.apiKey : savedKey
        self.useMockDataIfUnconfigured = UserDefaults.standard.object(forKey: "use_mock_data") as? Bool ?? true
    }

    public var isConfigured: Bool {
        return !supabaseURL.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
               !supabaseAnonKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    public var restEndpoint: String {
        let base = supabaseURL.trimmingCharacters(in: .whitespacesAndNewlines)
        if base.hasSuffix("/") {
            return "\(base)rest/v1"
        } else {
            return "\(base)/rest/v1"
        }
    }
}
