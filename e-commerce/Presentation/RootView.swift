//
//  RootView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

@MainActor
public struct RootView: View {
    @Bindable var authManager = AuthManager.shared

    public init() {}

    public var body: some View {
        Group {
            if authManager.isAuthenticated {
                MainTabBarView()
                    .transition(.asymmetric(insertion: .push(from: .trailing), removal: .opacity))
            } else {
                LoginView()
                    .transition(.asymmetric(insertion: .opacity, removal: .push(from: .leading)))
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: authManager.isAuthenticated)
        .task {
            await authManager.checkAuthSession()
        }
    }
}
