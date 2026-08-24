//
//  CartView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

public struct CartView: View {
    @Bindable var viewModel: CartViewModel
    @State private var showCheckoutSheet: Bool = false

    public init(viewModel: CartViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        NavigationStack {
            Group {
                if viewModel.items.isEmpty {
                    ContentUnavailableView(
                        "Your Shopping Bag is Empty",
                        systemImage: "bag",
                        description: Text("Items you add to your bag will appear here.")
                    )
                } else {
                    List {
                        // Section 1: Cart Items
                        Section(header: Text("Bag Items (\(viewModel.totalCount))")) {
                            ForEach(viewModel.items) { item in
                                CartItemRow(
                                    item: item,
                                    onIncrement: {
                                        AppleTheme.haptic(.light)
                                        Task {
                                            await viewModel.updateQuantity(itemId: item.id, quantity: item.quantity + 1)
                                        }
                                    },
                                    onDecrement: {
                                        AppleTheme.haptic(.light)
                                        Task {
                                            await viewModel.updateQuantity(itemId: item.id, quantity: item.quantity - 1)
                                        }
                                    }
                                )
                            }
                            .onDelete { indexSet in
                                for index in indexSet {
                                    let item = viewModel.items[index]
                                    Task {
                                        await viewModel.removeItem(itemId: item.id)
                                    }
                                }
                            }
                        }

                        // Section 2: Order Summary
                        Section(header: Text("Order Summary")) {
                            HStack {
                                Text("Sub-total")
                                    .foregroundColor(.secondary)
                                Spacer()
                                Text(String(format: "$%.2f", viewModel.subtotal))
                                    .font(.subheadline.weight(.semibold))
                                    .monospacedDigit()
                            }

                            HStack {
                                Text("VAT (8%)")
                                    .foregroundColor(.secondary)
                                Spacer()
                                Text(String(format: "$%.2f", viewModel.estimatedTax))
                                    .font(.subheadline.weight(.semibold))
                                    .monospacedDigit()
                            }

                            HStack {
                                Text("Shipping Fee")
                                    .foregroundColor(.secondary)
                                Spacer()
                                Text("FREE")
                                    .font(.subheadline.weight(.bold))
                                    .foregroundColor(AppleTheme.successGreen)
                            }

                            HStack {
                                Text("Total Amount")
                                    .font(.headline.weight(.bold))
                                Spacer()
                                Text(viewModel.formattedGrandTotal)
                                    .font(.title3.weight(.bold))
                                    .monospacedDigit()
                                    .foregroundColor(.primary)
                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                    .safeAreaInset(edge: .bottom) {
                        VStack(spacing: 0) {
                            Divider()
                            Button(action: {
                                AppleTheme.haptic(.medium)
                                showCheckoutSheet = true
                            }) {
                                HStack(spacing: 8) {
                                    Image(systemName: "applelogo")
                                    Text("Checkout Now")
                                        .fontWeight(.bold)
                                }
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(
                                    Capsule()
                                        .fill(Color.primary)
                                )
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(.ultraThinMaterial)
                        }
                    }
                }
            }
            .navigationTitle("Bag")
            .toolbar {
                if !viewModel.items.isEmpty {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Clear Bag") {
                            AppleTheme.haptic(.medium)
                            Task { await viewModel.clearCart() }
                        }
                        .foregroundColor(.red)
                    }
                }
            }
            .task {
                await viewModel.fetchCart()
            }
            .sheet(isPresented: $showCheckoutSheet) {
                CheckoutView(cartViewModel: viewModel)
            }
        }
    }
}

struct CartItemRow: View {
    let item: CartItem
    let onIncrement: () -> Void
    let onDecrement: () -> Void
    
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        HStack(spacing: 12) {
            // Product Image Box
            ZStack {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(Color(uiColor: .tertiarySystemBackground))

                AsyncImage(url: URL(string: item.product.imageURL)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .padding(6)
                } placeholder: {
                    ProgressView()
                }
            }
            .frame(width: 64, height: 64)

            // Product Details
            VStack(alignment: .leading, spacing: 3) {
                Text(item.product.name)
                    .font(.headline)
                    .lineLimit(1)

                if let color = item.selectedColor {
                    HStack(spacing: 4) {
                        Circle()
                            .fill(AppleTheme.hexColor(color.hexCode))
                            .frame(width: 8, height: 8)
                        Text(color.name)
                            .font(.caption)
                            .foregroundColor(.secondary)
                        if let storage = item.selectedStorage {
                            Text("• \(storage)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                } else if let storage = item.selectedStorage {
                    Text(storage)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Text(item.formattedTotalPrice)
                    .font(.subheadline.weight(.semibold))
                    .monospacedDigit()
                    .foregroundColor(.primary)
                    .padding(.top, 2)
            }

            Spacer()

            // Quantity Stepper Pill [- 1 +]
            HStack(spacing: 6) {
                Button(action: onDecrement) {
                    Image(systemName: "minus")
                        .font(.caption.weight(.bold))
                        .foregroundColor(.primary)
                        .frame(width: 26, height: 26)
                }

                Text("\(item.quantity)")
                    .font(.subheadline.weight(.bold))
                    .monospacedDigit()

                Button(action: onIncrement) {
                    Image(systemName: "plus")
                        .font(.caption.weight(.bold))
                        .foregroundColor(.primary)
                        .frame(width: 26, height: 26)
                }
            }
            .padding(.horizontal, 4)
            .padding(.vertical, 2)
            .background(
                Capsule()
                    .fill(Color(uiColor: .tertiarySystemBackground))
            )
            .buttonStyle(PlainButtonStyle())
        }
        .padding(.vertical, 4)
    }
}

