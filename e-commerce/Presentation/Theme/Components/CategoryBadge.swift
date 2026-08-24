//
//  CategoryBadge.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

public struct CategoryBadge: View {
    let category: Category
    let isSelected: Bool
    let action: () -> Void
    
    @Environment(\.colorScheme) private var colorScheme

    public init(category: Category, isSelected: Bool, action: @escaping () -> Void) {
        self.category = category
        self.isSelected = isSelected
        self.action = action
    }

    public var body: some View {
        Button(action: {
            AppleTheme.haptic(.light)
            action()
        }) {
            HStack(spacing: 6) {
                Image(systemName: category.sfSymbol)
                    .font(.subheadline)
                    .foregroundColor(isSelected ? .white : .primary)

                Text(category.name)
                    .font(.subheadline.weight(isSelected ? .semibold : .regular))
                    .foregroundColor(isSelected ? .white : .primary)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(isSelected ? AppleTheme.appleBlue : Color(uiColor: .secondarySystemBackground))
            )
            .overlay(
                Capsule()
                    .stroke(isSelected ? Color.clear : Color(uiColor: .separator).opacity(0.3), lineWidth: 0.5)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .accessibilityLabel("\(category.name) category, \(isSelected ? "selected" : "not selected")")
    }
}

