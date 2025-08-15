//
//  Color+Extensions.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI

extension Color {
    // MARK: - App Theme Colors (Updated for Mental Health App)
    
    static let joyPrimary = Color(hex: "8B7EC8") // Soft lavender
    static let joySecondary = Color(hex: "E8B4CB") // Soft pink
    static let joyBackground = Color(hex: "F8F6F0") // Warm cream
    static let joySecondaryBackground = Color(hex: "F0EDE5") // Lighter cream
    static let joyTertiaryBackground = Color(hex: "E8E4DB") // Even lighter cream
    
    // MARK: - Mental Health App Specific Colors
    static let mentalHealthPrimary = Color(hex: "9B8BB4") // Muted lavender
    static let mentalHealthSecondary = Color(hex: "D4C5E3") // Light lavender
    static let mentalHealthAccent = Color(hex: "F4A6CD") // Soft rose
    static let mentalHealthWarm = Color(hex: "F7E7CE") // Warm beige
    static let mentalHealthCalm = Color(hex: "B8D4E3") // Soft blue-grey
    
    // MARK: - Translucent Colors for Glass Effect
    static let glassBackground = Color.white.opacity(0.25)
    static let glassBorder = Color.white.opacity(0.3)
    static let glassShadow = Color.black.opacity(0.1)
    
    // MARK: - Mood Colors (Updated for Mental Health)
    
    static let moodVeryHappy = Color(hex: "FFD93D") // Warm yellow
    static let moodHappy = Color(hex: "6BCF7F") // Soft green
    static let moodNeutral = Color(hex: "A8A8A8") // Neutral grey
    static let moodCalm = Color(hex: "87CEEB") // Sky blue
    static let moodExcited = Color(hex: "FFB347") // Warm orange
    static let moodSad = Color(hex: "B8D4E3") // Soft blue-grey
    static let moodAnxious = Color(hex: "F4A6CD") // Soft rose
    static let moodStressed = Color(hex: "E8B4CB") // Light pink
    static let moodVerySad = Color(hex: "9B8BB4") // Muted lavender
    static let moodAngry = Color(hex: "E8A87C") // Soft coral
    
    // MARK: - Breathing Colors (Updated)
    
    static let breathingInhale = Color(hex: "87CEEB") // Sky blue
    static let breathingHold = Color(hex: "9B8BB4") // Muted lavender
    static let breathingExhale = Color(hex: "6BCF7F") // Soft green
    static let breathingRest = Color(hex: "F7E7CE") // Warm beige
    
    // MARK: - Utility Colors
    
    static let success = Color(hex: "6BCF7F") // Soft green
    static let warning = Color(hex: "FFB347") // Warm orange
    static let error = Color(hex: "E8A87C") // Soft coral
    static let info = Color(hex: "87CEEB") // Sky blue
    
    // MARK: - Gradient Colors (Updated)
    
    static let joyGradient = LinearGradient(
        colors: [mentalHealthPrimary, mentalHealthSecondary],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let moodGradient = LinearGradient(
        colors: [moodHappy, moodCalm, moodNeutral],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let breathingGradient = LinearGradient(
        colors: [breathingInhale, breathingHold, breathingExhale],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let mentalHealthGradient = LinearGradient(
        colors: [mentalHealthPrimary.opacity(0.8), mentalHealthSecondary.opacity(0.6)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    // MARK: - Dynamic Colors
    
    static let dynamicBackground = Color(.systemBackground)
    static let dynamicSecondaryBackground = Color(.secondarySystemBackground)
    static let dynamicTertiaryBackground = Color(.tertiarySystemBackground)
    static let dynamicLabel = Color(.label)
    static let dynamicSecondaryLabel = Color(.secondaryLabel)
    static let dynamicTertiaryLabel = Color(.tertiaryLabel)
    
    // MARK: - Custom Initializers
    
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
            (a, r, g, b) = (1, 1, 1, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
    
    // MARK: - Utility Methods
    
    func lighter(by percentage: CGFloat = 0.2) -> Color {
        return self.opacity(1.0 + percentage)
    }
    
    func darker(by percentage: CGFloat = 0.2) -> Color {
        return self.opacity(1.0 - percentage)
    }
    
    var isLight: Bool {
        // Simple brightness check - you might want to use a more sophisticated algorithm
        return self == .white || self == .clear
    }
    
    var isDark: Bool {
        return !isLight
    }
}
