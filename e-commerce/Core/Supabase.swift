//
//  Supabase.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

/// Helper struct to retrieve Supabase credentials from ProcessInfo Environment Variables, Info.plist, or fallback defaults.
public struct SupabaseEnv {
    public static var urlString: String {
        if let envURL = ProcessInfo.processInfo.environment["SUPABASE_URL"], !envURL.isEmpty {
            return envURL
        }
        if let infoURL = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_URL") as? String, !infoURL.isEmpty {
            return infoURL
        }
        return "https://oftpmadioshzsqxhirgv.supabase.co"
    }

    public static var apiKey: String {
        if let envKey = ProcessInfo.processInfo.environment["SUPABASE_ANON_KEY"], !envKey.isEmpty {
            return envKey
        }
        if let infoKey = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_ANON_KEY") as? String, !infoKey.isEmpty {
            return infoKey
        }
        return "sb_publishable_geDuaTFOw1G0v4fSBRdJMA_FqB9e3Ll"
    }
}

#if canImport(Supabase)
import Supabase

public let supabase = SupabaseClient(
    supabaseURL: URL(string: SupabaseEnv.urlString)!,
    supabaseKey: SupabaseEnv.apiKey
)
#else
public struct SupabaseConstants {
    public static var urlString: String { SupabaseEnv.urlString }
    public static var apiKey: String { SupabaseEnv.apiKey }
}
#endif
