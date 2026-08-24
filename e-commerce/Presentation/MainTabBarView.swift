//
//  MainTabBarView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

public struct MainTabBarView: View {
    @State private var cartViewModel = CartViewModel()

    public init() {}

    public var body: some View {
        TabView {
            HomeView(onAddToCart: { product in
                Task {
                    await cartViewModel.addProduct(product)
                }
            })
            .tabItem {
                Label("Store", systemImage: "storefront")
            }

            FavoritesView(onAddToCart: { product in
                Task {
                    await cartViewModel.addProduct(product)
                }
            })
            .tabItem {
                Label("Favorites", systemImage: "heart")
            }

            CartView(viewModel: cartViewModel)
                .tabItem {
                    Label("Bag", systemImage: "bag")
                }
                .badge(cartViewModel.totalCount)

            SupabaseSettingsView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle")
                }
        }
        .tint(AppleTheme.appleBlue)
    }
}

