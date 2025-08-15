//
//  MoodTrackingView.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI

struct MoodTrackingView: View {
    @EnvironmentObject var moodViewModel: MoodViewModel
    @State private var showingMoodPicker = false
    @State private var selectedTimeframe: Timeframe = .week
    
    var body: some View {
        NavigationView {
            ZStack {
                // Beautiful animated gradient background
                MoodAnimatedGradientBackground()
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Header with back button
                        MoodHeaderView()
                        
                        // Mental Condition Summary
                        MentalConditionSummaryCard()
                        
                        // Emotional Distribution
                        EmotionalDistributionCard()
                        
                        // Mood History Chart
                        MoodHistorySection()
                        
                        // Quick Solutions
                        QuickSolutionsCard()
                        
                        Spacer(minLength: 32)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 32)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingMoodPicker) {
                MoodPickerView()
            }
        }
    }
}

// MARK: - Mood Animated Gradient Background
struct MoodAnimatedGradientBackground: View {
    var body: some View {
        MoodMeshGradient()
            .ignoresSafeArea()
    }
}

// MARK: - Header View
struct MoodHeaderView: View {
    var body: some View {
        HStack {
            Button(action: {}) {
                Image(systemName: "chevron.left")
                    .font(.title3)
                    .foregroundColor(.dynamicLabel)
                    .frame(width: 32, height: 32)
                    .background(
                        Circle()
                            .fill(Color.glassBackground)
                            .overlay(
                                Circle()
                                    .stroke(Color.glassBorder, lineWidth: 1)
                            )
                    )
            }
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "chart.bar")
                    .font(.title3)
                    .foregroundColor(.dynamicLabel)
                    .frame(width: 32, height: 32)
                    .background(
                        Circle()
                            .fill(Color.glassBackground)
                            .overlay(
                                Circle()
                                    .stroke(Color.glassBorder, lineWidth: 1)
                            )
                    )
            }
        }
        .padding(.top, 8)
    }
}

// MARK: - Mental Condition Summary Card
struct MentalConditionSummaryCard: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("40%")
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundColor(.mentalHealthPrimary)
            
            Text("Your mental condition is Mid.")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.dynamicLabel)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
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
}

// MARK: - Emotional Distribution Card
struct EmotionalDistributionCard: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Emotional Distribution")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.dynamicLabel)
            
            // Bubble Chart
            ZStack {
                // Happy - Largest bubble, bottom right
                EmotionBubble(
                    emotion: "Happy",
                    size: 120,
                    position: CGPoint(x: 60, y: 80),
                    color: .moodHappy
                )
                
                // Angry - Medium-large bubble, bottom left
                EmotionBubble(
                    emotion: "Angry",
                    size: 100,
                    position: CGPoint(x: -50, y: 70),
                    color: .moodAngry
                )
                
                // Cry - Medium bubble, center bottom
                EmotionBubble(
                    emotion: "Cry",
                    size: 90,
                    position: CGPoint(x: 0, y: 90),
                    color: .moodSad
                )
                
                // Sad - Smallest bubble, top center
                EmotionBubble(
                    emotion: "Sad",
                    size: 70,
                    position: CGPoint(x: 0, y: -60),
                    color: .moodVerySad
                )
            }
            .frame(height: 200)
            
            // Analysis Text
            VStack(alignment: .leading, spacing: 12) {
                Text("Emotional Distribution (based on bubble sizes):")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.dynamicLabel)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("• Happy is still present, suggesting there are moments of positivity.")
                    Text("• Angry, Cry, and Sad are quite prominent, with \"Cry\" and \"Angry\" being relatively large.")
                    Text("• Sad is present but less dominant than \"Cry\" and \"Angry\"")
                }
                .font(.caption)
                .foregroundColor(.dynamicSecondaryLabel)
                
                Text("You're experiencing emotional turbulence, where negative feelings like anger and sadness are more active, possibly overpowering the positive moments. The presence of 'Happy' as the largest bubble may suggest you're still trying to hold onto or project positivity, but it might be surface-level or inconsistent compared to internal struggles.")
                    .font(.caption)
                    .foregroundColor(.dynamicSecondaryLabel)
                    .padding(.top, 8)
            }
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
}

// MARK: - Emotion Bubble
struct EmotionBubble: View {
    let emotion: String
    let size: CGFloat
    let position: CGPoint
    let color: Color
    
    var body: some View {
        ZStack {
            Circle()
                .fill(color.opacity(0.3))
                .frame(width: size, height: size)
                .overlay(
                    Circle()
                        .stroke(color.opacity(0.6), lineWidth: 2)
                )
            
            Text(emotion)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(color)
        }
        .offset(x: position.x, y: position.y)
    }
}

// MARK: - Mood History Section
struct MoodHistorySection: View {
    @EnvironmentObject var moodViewModel: MoodViewModel
    @State private var selectedTimeframe: Timeframe = .week
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Mood History")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.dynamicLabel)
                
                Spacer()
                
                Picker("Timeframe", selection: $selectedTimeframe) {
                    ForEach(Timeframe.allCases, id: \.self) { timeframe in
                        Text(timeframe.displayName).tag(timeframe)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .frame(width: 200)
            }
            
            if moodViewModel.isLoading {
                VStack(spacing: 20) {
                    ProgressView()
                        .scaleEffect(1.2)
                    Text("Loading mood data...")
                        .font(.subheadline)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                .frame(height: 200)
            } else if moodViewModel.moodHistory.isEmpty {
                EmptyMoodHistoryView()
            } else {
                MoodHistoryChart(
                    moodHistory: moodViewModel.moodHistory,
                    timeframe: selectedTimeframe
                )
            }
        }
    }
}

// MARK: - Empty Mood History View
struct EmptyMoodHistoryView: View {
    var body: some View {
        VStack(spacing: 24) {
            ZStack {
                Circle()
                    .fill(Color.mentalHealthPrimary.opacity(0.1))
                    .frame(width: 80, height: 80)
                
                Image(systemName: "heart")
                    .font(.system(size: 36))
                    .foregroundColor(.mentalHealthPrimary)
            }
            
            VStack(spacing: 16) {
                Text("Start Tracking Your Mood")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.dynamicLabel)
                
                Text("Track your daily moods to gain insights into your emotional well-being and build healthy habits.")
                    .font(.body)
                    .foregroundColor(.dynamicSecondaryLabel)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
        }
        .frame(height: 200)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.glassBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.glassBorder, lineWidth: 1)
                )
        )
    }
}

// MARK: - Mood History Chart
struct MoodHistoryChart: View {
    let moodHistory: [MoodRecord]
    let timeframe: Timeframe
    
    var body: some View {
        VStack(spacing: 20) {
            // Chart placeholder - in a real app, you'd implement a proper chart
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.glassBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.glassBorder, lineWidth: 1)
                    )
                    .frame(height: 200)
                
                VStack(spacing: 16) {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .font(.system(size: 48))
                        .foregroundColor(.dynamicSecondaryLabel)
                    
                    Text("Mood Chart")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.dynamicLabel)
                    
                    Text("Your mood over the past \(timeframe.displayName.lowercased())")
                        .font(.subheadline)
                        .foregroundColor(.dynamicSecondaryLabel)
                        .multilineTextAlignment(.center)
                }
            }
            
            // Mood Summary
            HStack(spacing: 24) {
                VStack(spacing: 8) {
                    Text("\(moodHistory.count)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.mentalHealthPrimary)
                    Text("Entries")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                VStack(spacing: 8) {
                    Text("\(averageMoodScore, specifier: "%.1f")")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.mentalHealthSecondary)
                    Text("Avg Score")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                VStack(spacing: 8) {
                    Text(mostFrequentMood?.description ?? "N/A")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.moodHappy)
                    Text("Most Common")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.glassBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.glassBorder, lineWidth: 1)
                )
                .shadow(color: .glassShadow, radius: 10, x: 0, y: 5)
        )
    }
    
    private var averageMoodScore: Double {
        guard !moodHistory.isEmpty else { return 0 }
        let totalScore = moodHistory.reduce(0) { $0 + $1.mood.score }
        return Double(totalScore) / Double(moodHistory.count)
    }
    
    private var mostFrequentMood: Mood? {
        let moodCounts = Dictionary(grouping: moodHistory, by: { $0.mood })
            .mapValues { $0.count }
        return moodCounts.max(by: { $0.value < $1.value })?.key
    }
}

// MARK: - Quick Solutions Card
struct QuickSolutionsCard: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Quick Solutions")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.dynamicLabel)
            
            VStack(spacing: 16) {
                // Complete focus of mind
                SolutionRow(
                    title: "Complete focus of mind",
                    duration: "10 mins",
                    color: .mentalHealthPrimary
                )
                
                // Deep sleep of mind
                SolutionRow(
                    title: "Deep sleep of mind",
                    duration: "15 mins",
                    color: .mentalHealthSecondary
                )
            }
            
            Button(action: {}) {
                Text("Find Quick Solutions")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.mentalHealthPrimary)
                    )
            }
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
}

// MARK: - Solution Row
struct SolutionRow: View {
    let title: String
    let duration: String
    let color: Color
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundColor(.dynamicLabel)
                
                Text(duration)
                    .font(.caption)
                    .foregroundColor(.dynamicSecondaryLabel)
            }
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "play.circle.fill")
                    .font(.title2)
                    .foregroundColor(color)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white.opacity(0.3))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.glassBorder, lineWidth: 1)
                )
        )
    }
}

#Preview {
    MoodTrackingView()
        .environmentObject(MoodViewModel())
}
