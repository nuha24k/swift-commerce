//
//  CheckoutViewModel.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation
import Observation

@Observable
@MainActor
public final class CheckoutViewModel {
    public var shippingName: String = "Sofwan Nuha Al Faruq"
    public var shippingAddress: String = "Jl. Apple Park No. 1, Jakarta"
    public var phoneNumber: String = "+62 812 3456 7890"
    public var paymentMethod: String = "Apple Pay"
    
    public private(set) var checkoutState: ViewState<Order> = .idle
    private let cartRepository: CartRepositoryProtocol

    public init(cartRepository: CartRepositoryProtocol? = nil) {
        self.cartRepository = cartRepository ?? DIContainer.shared.cartRepository
    }

    public func processCheckout(items: [CartItem]) async {
        checkoutState = .loading
        do {
            // Simulate brief payment processing delay
            try await Task.sleep(nanoseconds: 1_000_000_000)
            let order = try await cartRepository.checkout(items: items, shippingAddress: shippingAddress)
            checkoutState = .success(order)
        } catch {
            checkoutState = .failure(error.localizedDescription)
        }
    }
}
