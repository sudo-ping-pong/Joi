//
//  BreathingView.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI

struct BreathingView: View {
    @EnvironmentObject var breathingViewModel: BreathingViewModel
    @State private var showingSession = false
    @State private var selectedType: BreathingSession.BreathingType = .box
    
    var body: some View {
        NavigationView {
            ZStack {
                // Beautiful animated gradient background
                BreathingAnimatedGradientBackground()
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Header
                        HeaderView()
                        
                        // Quick Start Session
                        QuickStartCard()
                        
                        // Breathing Techniques
                        BreathingTechniquesSection()
                        
                        // Session History
                        if !breathingViewModel.sessionHistory.isEmpty {
                            SessionHistorySection()
                        }
                        
                        Spacer(minLength: 32)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 32)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingSession) {
                BreathingSessionView(breathingType: selectedType)
            }
        }
    }
}

// MARK: - Breathing Animated Gradient Background
struct BreathingAnimatedGradientBackground: View {
    var body: some View {
        BreathingMeshGradient()
            .ignoresSafeArea()
    }
}

// MARK: - Header View
struct HeaderView: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Breathe & Meditate")
                        .font(.title2)
                        .fontWeight(.medium)
                        .foregroundColor(.dynamicSecondaryLabel)
                    
                    Text("Find your inner peace")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.dynamicLabel)
                }
                Spacer()
            }
            .padding(.top, 8)
        }
    }
}

// MARK: - Quick Start Card
struct QuickStartCard: View {
    @EnvironmentObject var breathingViewModel: BreathingViewModel
    @State private var showingSession = false
    
    var body: some View {
        Button(action: { showingSession = true }) {
            HStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(Color.breathingInhale.opacity(0.2))
                        .frame(width: 64, height: 64)
                        .overlay(
                            Circle()
                                .stroke(Color.breathingInhale.opacity(0.4), lineWidth: 2)
                        )
                    
                    Image(systemName: "wind")
                        .font(.system(size: 28))
                        .foregroundColor(.breathingInhale)
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("Start Breathing Session")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.dynamicLabel)
                    
                    Text("Take a moment to breathe and center yourself")
                        .font(.subheadline)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                Spacer()
                
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 32))
                    .foregroundColor(.breathingInhale)
            }
            .padding(24)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.glassBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(Color.glassBorder, lineWidth: 1)
                    )
                    .shadow(color: .glassShadow, radius: 12, x: 0, y: 6)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .sheet(isPresented: $showingSession) {
            BreathingSessionView(breathingType: .box)
        }
    }
}

// MARK: - Breathing Techniques Section
struct BreathingTechniquesSection: View {
    @State private var selectedType: BreathingSession.BreathingType = .box
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Breathing Techniques")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.dynamicLabel)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                ForEach(BreathingSession.BreathingType.allCases, id: \.self) { type in
                    BreathingTechniqueCard(
                        type: type,
                        isSelected: selectedType == type
                    ) {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedType = type
                        }
                    }
                }
            }
        }
    }
}

// MARK: - Breathing Technique Card
struct BreathingTechniqueCard: View {
    let type: BreathingSession.BreathingType
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 16) {
                ZStack {
                    Circle()
                        .fill(isSelected ? type.color.opacity(0.2) : Color.glassBackground)
                        .frame(width: 48, height: 48)
                        .overlay(
                            Circle()
                                .stroke(isSelected ? type.color.opacity(0.6) : Color.glassBorder, lineWidth: 1)
                        )
                    
                    Image(systemName: "wind")
                        .font(.title2)
                        .foregroundColor(type.color)
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    Text(type.description)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.dynamicLabel)
                    
                    Text(type.instruction)
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                        .lineLimit(2)
                }
                
                Spacer()
                
                HStack {
                    Text("\(Int(type.recommendedDuration / 60)) min")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(type.color)
                    
                    Spacer()
                    
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.title3)
                            .foregroundColor(type.color)
                    }
                }
            }
            .padding(20)
            .frame(height: 160)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(isSelected ? type.color.opacity(0.05) : Color.glassBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(isSelected ? type.color : Color.glassBorder, lineWidth: 1)
                    )
                    .shadow(color: .glassShadow, radius: 8, x: 0, y: 4)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Session History Section
struct SessionHistorySection: View {
    @EnvironmentObject var breathingViewModel: BreathingViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Recent Sessions")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.dynamicLabel)
            
            LazyVStack(spacing: 16) {
                ForEach(breathingViewModel.sessionHistory.prefix(5)) { session in
                    SessionHistoryCard(session: session)
                }
            }
        }
    }
}

// MARK: - Session History Card
struct SessionHistoryCard: View {
    let session: BreathingSession
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(session.type.color.opacity(0.2))
                    .frame(width: 48, height: 48)
                    .overlay(
                        Circle()
                            .stroke(session.type.color.opacity(0.4), lineWidth: 1)
                    )
                
                Image(systemName: "wind")
                    .font(.title3)
                    .foregroundColor(session.type.color)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(session.type.description)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.dynamicLabel)
                
                Text("\(session.duration) minutes • \(session.shortDate)")
                    .font(.subheadline)
                    .foregroundColor(.dynamicSecondaryLabel)
            }
            
            Spacer()
            
            if session.completed {
                Image(systemName: "checkmark.circle.fill")
                    .font(.title3)
                    .foregroundColor(.success)
            } else {
                Image(systemName: "clock")
                    .font(.title3)
                    .foregroundColor(.dynamicSecondaryLabel)
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.glassBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.glassBorder, lineWidth: 1)
                )
                .shadow(color: .glassShadow, radius: 8, x: 0, y: 4)
        )
    }
}

// MARK: - Breathing Session View
struct BreathingSessionView: View {
    let breathingType: BreathingSession.BreathingType
    @EnvironmentObject var breathingViewModel: BreathingViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var isActive = false
    @State private var currentPhase = "Inhale"
    @State private var timeRemaining = 0
    @State private var totalTime = 0
    
    @State private var timer: Timer?
    
    var body: some View {
        NavigationView {
            ZStack {
                // Beautiful background gradient
                LinearGradient(
                    colors: [
                        breathingType.color.opacity(0.1),
                        Color.mentalHealthWarm.opacity(0.05)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Session Header
                    VStack(spacing: 24) {
                        Text(breathingType.description)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.dynamicLabel)
                        
                        Text(breathingType.instruction)
                            .font(.title3)
                            .foregroundColor(.dynamicSecondaryLabel)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)
                    }
                    .padding(.top, 40)
                    
                    Spacer()
                    
                    // Breathing Animation
                    ZStack {
                        Circle()
                            .fill(breathingType.color.opacity(0.1))
                            .frame(width: 200, height: 200)
                            .overlay(
                                Circle()
                                    .stroke(breathingType.color.opacity(0.3), lineWidth: 2)
                            )
                        
                        Circle()
                            .fill(breathingType.color.opacity(0.3))
                            .frame(width: 150, height: 150)
                            .scaleEffect(isActive ? 1.2 : 0.8)
                            .animation(.easeInOut(duration: 4).repeatForever(autoreverses: true), value: isActive)
                        
                        VStack(spacing: 16) {
                            Text(currentPhase)
                                .font(.title)
                                .fontWeight(.semibold)
                                .foregroundColor(breathingType.color)
                            
                            Text("\(timeRemaining)s")
                                .font(.system(size: 48, weight: .bold, design: .rounded))
                                .foregroundColor(.dynamicLabel)
                        }
                    }
                    .padding(.vertical, 40)
                    
                    Spacer()
                    
                    // Controls
                    VStack(spacing: 24) {
                        if !isActive {
                            Button(action: startSession) {
                                Text("Start Session")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(breathingType.color)
                                            .shadow(color: .glassShadow, radius: 8, x: 0, y: 4)
                                    )
                            }
                            .padding(.horizontal, 20)
                        } else {
                            Button(action: stopSession) {
                                Text("End Session")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(Color.error)
                                            .shadow(color: .glassShadow, radius: 8, x: 0, y: 4)
                                    )
                            }
                            .padding(.horizontal, 20)
                        }
                        
                        Text("Total time: \(totalTime)s")
                            .font(.subheadline)
                            .foregroundColor(.dynamicSecondaryLabel)
                    }
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("Breathing Session")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                    .foregroundColor(.dynamicSecondaryLabel)
                }
            }
            .onReceive(Timer.publish(every: 1, on: .main, in: .common).autoconnect()) { _ in
                if isActive && timeRemaining > 0 {
                    timeRemaining -= 1
                    totalTime += 1
                    updateBreathingPhase()
                }
            }
            .onAppear {
                timeRemaining = Int(breathingType.recommendedDuration)
            }
        }
    }
    
    private func startSession() {
        isActive = true
        totalTime = 0
    }
    
    private func stopSession() {
        isActive = false
        breathingViewModel.addSession(
            type: breathingType,
            duration: TimeInterval(totalTime),
            completed: timeRemaining == 0
        )
    }
    
    private func updateBreathingPhase() {
        let cycleTime = 8 // 4 seconds inhale + 4 seconds exhale
        let cyclePosition = totalTime % cycleTime
        
        if cyclePosition < 4 {
            currentPhase = "Inhale"
        } else {
            currentPhase = "Exhale"
        }
    }
}

#Preview {
    BreathingView()
        .environmentObject(BreathingViewModel())
}
