//
//  DesignSystem.swift
//  Shefra
//
//  Design system with colors, typography, and styling
//

import SwiftUI

// MARK: - Colors
extension Color {
    // Primary Brand Colors
    static let primary = Color(hex: "10B981") // Vibrant emerald green
    static let primaryDark = Color(hex: "059669")
    static let primaryLight = Color(hex: "34D399")
    
    // Secondary Colors
    static let secondary = Color(hex: "8B5CF6") // Purple
    static let accent = Color(hex: "F59E0B") // Amber
    static let accentRed = Color(hex: "EF4444")
    
    // Neutral Colors
    static let textPrimary = Color(hex: "1F2937")
    static let textSecondary = Color(hex: "6B7280")
    static let textTertiary = Color(hex: "9CA3AF")
    
    // Background Colors
    static let appBackground = Color(hex: "F9FAFB")
    static let cardBackground = Color.white
    static let surfaceBackground = Color(hex: "F3F4F6")
    
    // Semantic Colors
    static let success = Color(hex: "10B981")
    static let warning = Color(hex: "F59E0B")
    static let error = Color(hex: "EF4444")
    static let info = Color(hex: "3B82F6")
    
    // Helper to create color from hex
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Typography
struct AppTypography {
    // Font Families
    static let mainFont = "System"
    
    // Font Sizes
    static let largeTitle: CGFloat = 34
    static let title1: CGFloat = 28
    static let title2: CGFloat = 22
    static let title3: CGFloat = 20
    static let headline: CGFloat = 17
    static let body: CGFloat = 17
    static let callout: CGFloat = 16
    static let subheadline: CGFloat = 15
    static let footnote: CGFloat = 13
    static let caption: CGFloat = 12
}

// MARK: - Spacing
struct AppSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let xxl: CGFloat = 48
}

// MARK: - Corner Radius
struct AppRadius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 24
    static let full: CGFloat = 999
}

// MARK: - Shadows
struct AppShadow {
    static let small = Shadow(color: Color.black.opacity(0.1), radius: 4, y: 2)
    static let medium = Shadow(color: Color.black.opacity(0.1), radius: 8, y: 4)
    static let large = Shadow(color: Color.black.opacity(0.15), radius: 16, y: 8)
}

struct Shadow {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
    
    init(color: Color, radius: CGFloat, x: CGFloat = 0, y: CGFloat = 0) {
        self.color = color
        self.radius = radius
        self.x = x
        self.y = y
    }
}

// MARK: - View Modifiers
extension View {
    func cardStyle() -> some View {
        self
            .background(Color.cardBackground)
            .cornerRadius(AppRadius.md)
            .shadow(color: AppShadow.small.color, radius: AppShadow.small.radius, x: AppShadow.small.x, y: AppShadow.small.y)
    }
    
    func primaryButton() -> some View {
        self
            .font(.system(size: AppTypography.headline, weight: .semibold))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                LinearGradient(
                    colors: [Color.primary, Color.primaryDark],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(AppRadius.md)
            .shadow(color: Color.primary.opacity(0.3), radius: 8, y: 4)
    }
    
    func secondaryButton() -> some View {
        self
            .font(.system(size: AppTypography.headline, weight: .semibold))
            .foregroundColor(.primary)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Color.primary.opacity(0.1))
            .cornerRadius(AppRadius.md)
    }
    
    func textFieldStyle() -> some View {
        self
            .font(.system(size: AppTypography.body))
            .padding()
            .background(Color.surfaceBackground)
            .cornerRadius(AppRadius.md)
            .overlay(
                RoundedRectangle(cornerRadius: AppRadius.md)
                    .stroke(Color.textTertiary.opacity(0.2), lineWidth: 1)
            )
    }
}
