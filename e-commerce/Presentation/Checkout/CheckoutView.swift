//
//  CheckoutView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

public struct CheckoutView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: CheckoutViewModel
    @Bindable var cartViewModel: CartViewModel

    public init(cartViewModel: CartViewModel) {
        self.cartViewModel = cartViewModel
        self._viewModel = State(initialValue: CheckoutViewModel())
    }

    public var body: some View {
        NavigationStack {
            Group {
                if case .success(let order) = viewModel.checkoutState {
                    // Success View
                    VStack(spacing: 20) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 72))
                            .foregroundColor(AppleTheme.successGreen)
                            .padding(.top, 40)

                        Text("Order Confirmed!")
                            .font(.largeTitle.weight(.bold))

                        Text("Thank you for your Apple Store purchase.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("Order ID")
                                    .foregroundColor(.secondary)
                                Spacer()
                                Text(order.id.prefix(8).uppercased())
                                    .font(.subheadline.weight(.semibold))
                                    .monospacedDigit()
                            }

                            HStack {
                                Text("Amount Paid")
                                    .foregroundColor(.secondary)
                                Spacer()
                                Text(String(format: "$%.2f", order.totalAmount))
                                    .font(.subheadline.weight(.bold))
                                    .monospacedDigit()
                                    .foregroundColor(.primary)
                            }

                            HStack {
                                Text("Delivery to")
                                    .foregroundColor(.secondary)
                                Spacer()
                                Text(order.shippingAddress)
                                    .font(.subheadline)
                                    .lineLimit(1)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(18)
                        .background(Color(uiColor: .secondarySystemGroupedBackground))
                        .cornerRadius(18)
                        .padding(.horizontal, 16)

                        Spacer()

                        Button(action: {
                            AppleTheme.haptic(.medium)
                            Task {
                                await cartViewModel.fetchCart()
                                dismiss()
                            }
                        }) {
                            Text("Done")
                                .font(.headline.weight(.bold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    Capsule()
                                        .fill(AppleTheme.appleBlue)
                                )
                                .padding(.horizontal, 16)
                        }
                        .padding(.bottom, 20)
                    }
                } else {
                    Form {
                        Section("Shipping Details") {
                            TextField("Full Name", text: $viewModel.shippingName)
                            TextField("Shipping Address", text: $viewModel.shippingAddress)
                            TextField("Phone Number", text: $viewModel.phoneNumber)
                        }

                        Section("Payment Method") {
                            HStack {
                                Image(systemName: "applelogo")
                                Text("Apple Pay")
                                Spacer()
                                Image(systemName: "checkmark")
                                    .foregroundColor(AppleTheme.appleBlue)
                            }
                        }

                        Section("Order Summary") {
                            HStack {
                                Text("Items (\(cartViewModel.totalCount))")
                                    .foregroundColor(.secondary)
                                Spacer()
                                Text(String(format: "$%.2f", cartViewModel.subtotal))
                                    .font(.subheadline.weight(.semibold))
                                    .monospacedDigit()
                            }
                            HStack {
                                Text("Tax & Shipping")
                                    .foregroundColor(.secondary)
                                Spacer()
                                Text(String(format: "$%.2f", cartViewModel.estimatedTax))
                                    .font(.subheadline.weight(.semibold))
                                    .monospacedDigit()
                            }
                            HStack {
                                Text("Total Amount")
                                    .font(.headline.weight(.bold))
                                Spacer()
                                Text(cartViewModel.formattedGrandTotal)
                                    .font(.title3.weight(.bold))
                                    .monospacedDigit()
                                    .foregroundColor(.primary)
                            }
                        }
                    }
                    .navigationTitle("Checkout")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") { dismiss() }
                        }
                    }
                    .safeAreaInset(edge: .bottom) {
                        VStack(spacing: 0) {
                            Divider()
                            Button(action: {
                                AppleTheme.haptic(.medium)
                                Task {
                                    await viewModel.processCheckout(items: cartViewModel.items)
                                }
                            }) {
                                HStack(spacing: 8) {
                                    if viewModel.checkoutState.isLoading {
                                        ProgressView().tint(.white)
                                    } else {
                                        Image(systemName: "lock.fill")
                                        Text("Pay \(cartViewModel.formattedGrandTotal)")
                                            .fontWeight(.bold)
                                    }
                                }
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    Capsule()
                                        .fill(Color.primary)
                                )
                            }
                            .disabled(viewModel.checkoutState.isLoading)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(.ultraThinMaterial)
                        }
                    }
                }
            }
        }
    }
}

