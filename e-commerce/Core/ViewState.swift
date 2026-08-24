//
//  ViewState.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import Foundation

/// Unified ViewState enum for reactive MVVM architecture across the app.
public enum ViewState<Value: Sendable>: Sendable {
    case idle
    case loading
    case success(Value)
    case failure(String)
    
    public var isLoading: Bool {
        if case .loading = self { return true }
        return false
    }
    
    public var value: Value? {
        if case .success(let val) = self { return val }
        return nil
    }
    
    public var errorMessage: String? {
        if case .failure(let msg) = self { return msg }
        return nil
    }
}
