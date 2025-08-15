//
//  ColorfulXMeshGradient.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI
import ColorfulX

// MARK: - ColorfulX Mesh Gradient Views

struct HomeMeshGradient: View {
    @State private var colors: [Color] = ColorfulPreset.aurora.colors.map { Color($0) }
    
    var body: some View {
        ColorfulView(color: $colors)
            .ignoresSafeArea()
    }
}

struct MoodMeshGradient: View {
    @State private var colors: [Color] = ColorfulPreset.sunset.colors.map { Color($0) }
    
    var body: some View {
        ColorfulView(color: $colors)
            .ignoresSafeArea()
    }
}

struct BreathingMeshGradient: View {
    @State private var colors: [Color] = ColorfulPreset.ocean.colors.map { Color($0) }
    
    var body: some View {
        ColorfulView(color: $colors)
            .ignoresSafeArea()
    }
}

struct OnboardingMeshGradient: View {
    @State private var colors: [Color] = ColorfulPreset.aurora.colors.map { Color($0) }
    
    var body: some View {
        ColorfulView(color: $colors)
            .ignoresSafeArea()
    }
}

// MARK: - Custom Mental Health Presets
extension ColorfulPreset {
    static let mentalHealth = MentalHealthPreset()
}

struct MentalHealthPreset {
    let calm: [Color] = [
        Color(hex: "87CEEB"), // Sky blue
        Color(hex: "B8D4E3"), // Soft blue-grey
        Color(hex: "D4C5E3"), // Light lavender
        Color(hex: "F7E7CE")  // Warm beige
    ]
    
    let mood: [Color] = [
        Color(hex: "6BCF7F"), // Soft green
        Color(hex: "FFD93D"), // Warm yellow
        Color(hex: "F4A6CD"), // Soft rose
        Color(hex: "B8D4E3")  // Soft blue-grey
    ]
    
    let breathing: [Color] = [
        Color(hex: "87CEEB"), // Sky blue
        Color(hex: "9B8BB4"), // Muted lavender
        Color(hex: "6BCF7F"), // Soft green
        Color(hex: "F7E7CE")  // Warm beige
    ]
    
    let welcoming: [Color] = [
        Color(hex: "9B8BB4"), // Muted lavender
        Color(hex: "F7E7CE"), // Warm beige
        Color(hex: "B8D4E3"), // Soft blue-grey
        Color(hex: "D4C5E3")  // Light lavender
    ]
}

// MARK: - Enhanced Mesh Gradient Views with Custom Presets
struct HomeMeshGradientEnhanced: View {
    @State private var colors: [Color] = MentalHealthPreset().calm
    @State private var speed: Double = 0.8
    @State private var noise: Double = 0.3
    @State private var transitionSpeed: Double = 1.2
    
    var body: some View {
        ColorfulView(
            color: $colors,
            speed: $speed,
            noise: $noise,
            transitionSpeed: $transitionSpeed
        )
        .ignoresSafeArea()
    }
}

struct MoodMeshGradientEnhanced: View {
    @State private var colors: [Color] = MentalHealthPreset().mood
    @State private var speed: Double = 0.6
    @State private var noise: Double = 0.4
    @State private var transitionSpeed: Double = 1.0
    
    var body: some View {
        ColorfulView(
            color: $colors,
            speed: $speed,
            noise: $noise,
            transitionSpeed: $transitionSpeed
        )
        .ignoresSafeArea()
    }
}

struct BreathingMeshGradientEnhanced: View {
    @State private var colors: [Color] = MentalHealthPreset().breathing
    @State private var speed: Double = 0.4
    @State private var noise: Double = 0.2
    @State private var transitionSpeed: Double = 0.8
    
    var body: some View {
        ColorfulView(
            color: $colors,
            speed: $speed,
            noise: $noise,
            transitionSpeed: $transitionSpeed
        )
        .ignoresSafeArea()
    }
}

struct OnboardingMeshGradientEnhanced: View {
    @State private var colors: [Color] = MentalHealthPreset().welcoming
    @State private var speed: Double = 0.5
    @State private var noise: Double = 0.3
    @State private var transitionSpeed: Double = 1.5
    
    var body: some View {
        ColorfulView(
            color: $colors,
            speed: $speed,
            noise: $noise,
            transitionSpeed: $transitionSpeed
        )
        .ignoresSafeArea()
    }
}

#Preview {
    HomeMeshGradient()
}
