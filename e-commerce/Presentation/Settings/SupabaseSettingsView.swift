//
//  SupabaseSettingsView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

@MainActor
public struct SupabaseSettingsView: View {
    @Bindable var config = SupabaseConfig.shared
    @Bindable var authManager = AuthManager.shared
    @State private var connectionStatus: String? = nil

    public init() {}

    public var body: some View {
        NavigationStack {
            Form {
                // User Profile Header Section
                if let user = authManager.currentUser {
                    Section {
                        HStack(spacing: 16) {
                            ZStack {
                                Circle()
                                    .fill(AppleTheme.appleBlue.opacity(0.12))
                                    .frame(width: 58, height: 58)

                                Image(systemName: "person.crop.circle.fill")
                                    .font(.title)
                                    .foregroundColor(AppleTheme.appleBlue)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Text(user.name)
                                    .font(.headline.weight(.bold))

                                Text(user.email)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)

                                Text("Apple Member since \(user.memberSince)")
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 6)

                        Button(role: .destructive, action: {
                            AppleTheme.haptic(.medium)
                            Task {
                                await authManager.logout()
                            }
                        }) {
                            HStack {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                Text("Sign Out of Apple ID")
                            }
                            .foregroundColor(.red)
                        }
                    }
                }

                Section {
                    HStack(spacing: 12) {
                        Image(systemName: "bolt.horizontal.fill")
                            .font(.title2)
                            .foregroundColor(AppleTheme.successGreen)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Supabase Backend")
                                .font(.headline)
                            Text(config.isConfigured ? "Connected to Cloud DB" : "Running on Local Demo Mode")
                                .font(.caption)
                                .foregroundColor(config.isConfigured ? .green : .orange)
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section(header: Text("Supabase Credentials"), footer: Text("Paste your Supabase Project URL and Anon Key from your Supabase Dashboard -> Project Settings -> API.")) {
                    TextField("Project URL (https://xxxx.supabase.co)", text: $config.supabaseURL)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)

                    SecureField("Anon Public Key", text: $config.supabaseAnonKey)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                }

                Section("Offline & Fallback") {
                    Toggle("Use Local Mock Data fallback", isOn: $config.useMockDataIfUnconfigured)
                }

                Section("Database Status") {
                    Button(action: testConnection) {
                        HStack {
                            Image(systemName: "arrow.clockwise")
                            Text("Test Supabase Connection")
                        }
                    }

                    if let status = connectionStatus {
                        Text(status)
                            .font(.caption)
                            .foregroundColor(status.contains("Success") ? .green : .red)
                    }
                }

                Section("SQL Schema Reference") {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Need to create database tables?")
                            .font(.subheadline.weight(.semibold))
                        Text("Check the included 'Supabase/schema.sql' file in the workspace project directory to create products, categories, and cart tables with 1 click!")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Account")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private func testConnection() {
        AppleTheme.haptic(.light)
        Task {
            guard config.isConfigured else {
                connectionStatus = "Missing Supabase URL or Anon Key."
                return
            }
            connectionStatus = "Testing connection..."
            do {
                let dtos: [ProductDTO] = try await SupabaseService.shared.fetch(table: "products")
                connectionStatus = "Success! Fetched \(dtos.count) products from Supabase."
            } catch {
                connectionStatus = "Error: \(error.localizedDescription)"
            }
        }
    }
}

