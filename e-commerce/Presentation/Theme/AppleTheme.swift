//
//  AppleTheme.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI
import UIKit

public enum AppleTheme {
    /// Signature Apple Store Blue (#0071E3)
    public static let appleBlue = Color(red: 0.0, green: 0.443, blue: 0.890)
    
    /// Accent color for success states
    public static let successGreen = Color.green
    
    /// Parse hex color string (e.g. "#4B4E53" -> Color)
    public static func hexColor(_ hex: String) -> Color {
        var cleanHex = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        if cleanHex.count == 6 {
            cleanHex += "FF"
        }
        var rgbValue: UInt64 = 0
        Scanner(string: cleanHex).scanHexInt64(&rgbValue)
        
        let r = Double((rgbValue & 0xFF000000) >> 24) / 255.0
        let g = Double((rgbValue & 0x00FF0000) >> 16) / 255.0
        let b = Double((rgbValue & 0x0000FF00) >> 8) / 255.0
        let a = Double(rgbValue & 0x000000FF) / 255.0
        
        return Color(red: r, green: g, blue: b, opacity: a)
    }

    /// Trigger Haptic Feedback (HIG Motion & Interaction section 8)
    public static func haptic(_ style: UIImpactFeedbackGenerator.FeedbackStyle = .medium) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
}

