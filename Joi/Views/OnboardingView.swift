//
//  OnboardingView.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @State private var showingMainApp = false
    
    let onboardingPages = [
        OnboardingPage(
            title: "Find Balance in your life with equilibrium.",
            subtitle: "Take a moment for yourself. Reflect, recharge, and realign. Your balance starts here.",
            imageName: "onboarding1",
            backgroundColor: Color.mentalHealthWarm
        ),
        OnboardingPage(
            title: "Track Your Emotional Journey",
            subtitle: "Monitor your moods, understand patterns, and discover what brings you peace and joy.",
            imageName: "onboarding2",
            backgroundColor: Color.mentalHealthCalm
        ),
        OnboardingPage(
            title: "Practice Mindfulness",
            subtitle: "Learn breathing techniques, meditation, and journaling to cultivate inner calm.",
            imageName: "onboarding3",
            backgroundColor: Color.mentalHealthSecondary
        )
    ]
    
    var body: some View {
        ZStack {
            // Beautiful animated gradient background
            OnboardingAnimatedGradientBackground()
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Page content
                TabView(selection: $currentPage) {
                    ForEach(0..<onboardingPages.count, id: \.self) { index in
                        OnboardingPageView(page: onboardingPages[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .animation(.easeInOut, value: currentPage)
                
                // Bottom section with pagination and button
                VStack(spacing: 24) {
                    // Page indicators
                    HStack(spacing: 8) {
                        ForEach(0..<onboardingPages.count, id: \.self) { index in
                            Circle()
                                .fill(index == currentPage ? Color.mentalHealthPrimary : Color.mentalHealthPrimary.opacity(0.3))
                                .frame(width: 8, height: 8)
                                .animation(.easeInOut, value: currentPage)
                        }
                    }
                    
                    // Action button
                    Button(action: {
                        if currentPage < onboardingPages.count - 1 {
                            withAnimation {
                                currentPage += 1
                            }
                        } else {
                            completeOnboarding()
                        }
                    }) {
                        Text(currentPage < onboardingPages.count - 1 ? "Continue" : "Start Now")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.mentalHealthPrimary)
                                    .shadow(color: .glassShadow, radius: 8, x: 0, y: 4)
                            )
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.bottom, 40)
            }
        }
    }
    
    private func completeOnboarding() {
        // Post notification to complete onboarding
        NotificationCenter.default.post(name: .onboardingCompleted, object: nil)
    }
}

// MARK: - Onboarding Page
struct OnboardingPage: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let imageName: String
    let backgroundColor: Color
}

// MARK: - Onboarding Page View
struct OnboardingPageView: View {
    let page: OnboardingPage
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            // Main content
            VStack(spacing: 32) {
                // Title
                Text(page.title)
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.dynamicLabel)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
                
                // Subtitle
                Text(page.subtitle)
                    .font(.body)
                    .foregroundColor(.dynamicSecondaryLabel)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .lineSpacing(4)
            }
            
            Spacer()
            
            // Image placeholder (in a real app, you'd use actual images)
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(page.backgroundColor.opacity(0.2))
                    .frame(width: 280, height: 200)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(page.backgroundColor.opacity(0.4), lineWidth: 2)
                    )
                
                VStack(spacing: 16) {
                    Image(systemName: getIconForPage(page))
                        .font(.system(size: 48))
                        .foregroundColor(page.backgroundColor)
                    
                    Text("Illustration")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
            }
            
            Spacer()
        }
        .padding(.horizontal, 20)
    }
    
    private func getIconForPage(_ page: OnboardingPage) -> String {
        switch page.title {
        case let title where title.contains("Balance"):
            return "scalemass"
        case let title where title.contains("Track"):
            return "heart.fill"
        case let title where title.contains("Mindfulness"):
            return "leaf.fill"
        default:
            return "star.fill"
        }
    }
}

// MARK: - Onboarding Animated Gradient Background
struct OnboardingAnimatedGradientBackground: View {
    var body: some View {
        OnboardingMeshGradient()
            .ignoresSafeArea()
    }
}

#Preview {
    OnboardingView()
}
