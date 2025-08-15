//
//  ContentView.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var moodViewModel: MoodViewModel
    @EnvironmentObject var journalViewModel: JournalViewModel
    @EnvironmentObject var breathingViewModel: BreathingViewModel
    @EnvironmentObject var progressViewModel: ProgressViewModel
    
    @State private var selectedTab = 0
    @State private var showingMoodPicker = false
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Home/Dashboard Tab
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            // Mood Tracking Tab
            MoodTrackingView()
                .tabItem {
                    Image(systemName: "heart.fill")
                    Text("Mood")
                }
                .tag(1)
            
            // Breathing & Meditation Tab
            BreathingView()
                .tabItem {
                    Image(systemName: "wind")
                    Text("Breathe")
                }
                .tag(2)
            
            // Journal Tab
            JournalView()
                .tabItem {
                    Image(systemName: "book.fill")
                    Text("Journal")
                }
                .tag(3)
            
            // Progress Tab
            WellnessProgressView()
                .tabItem {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                    Text("Progress")
                }
                .tag(4)
        }
        .accentColor(.mentalHealthPrimary)
        .sheet(isPresented: $showingMoodPicker) {
            MoodPickerView()
        }
    }
}

// MARK: - Home View
struct HomeView: View {
    @EnvironmentObject var moodViewModel: MoodViewModel
    @EnvironmentObject var progressViewModel: ProgressViewModel
    @State private var showingMoodPicker = false
    @State private var gradientOffset: CGFloat = 0
    
    var body: some View {
        NavigationView {
            ZStack {
                // Beautiful animated gradient background
                AnimatedGradientBackground()
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Welcome Header with Profile
                        WelcomeHeaderView()
                        
                        // Today's Thoughts Section
                        TodaysThoughtsCard()
                        
                        // Your Condition Card
                        YourConditionCard()
                        
                        // Quick Actions
                        QuickActionsSection()
                        
                        // Progress Summary
                        if progressViewModel.overallProgress.currentStreak > 0 {
                            ProgressSummaryCard()
                        }
                        
                        // Daily Inspiration
                        DailyInspirationCard()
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

// MARK: - Animated Gradient Background
struct AnimatedGradientBackground: View {
    var body: some View {
        HomeMeshGradient()
            .ignoresSafeArea()
    }
}

// MARK: - Welcome Header
struct WelcomeHeaderView: View {
    var body: some View {
        HStack {
            // Profile Picture
            ZStack {
                Circle()
                    .fill(Color.mentalHealthPrimary.opacity(0.2))
                    .frame(width: 50, height: 50)
                
                Image(systemName: "person.fill")
                    .font(.title2)
                    .foregroundColor(.mentalHealthPrimary)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Good Morning, Jennifer!")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.dynamicLabel)
                
                Text("How are you doing today?")
                    .font(.subheadline)
                    .foregroundColor(.dynamicSecondaryLabel)
            }
            
            Spacer()
            
            // More options button
            Button(action: {}) {
                Image(systemName: "ellipsis")
                    .font(.title3)
                    .foregroundColor(.dynamicSecondaryLabel)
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

// MARK: - Today's Thoughts Card
struct TodaysThoughtsCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "lightbulb.fill")
                    .font(.title2)
                    .foregroundColor(.mentalHealthAccent)
                
                Text("Today's Thoughts")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.mentalHealthAccent)
            }
            
            Text("Healing isn't linear. Honor your pace.")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.dynamicLabel)
                .multilineTextAlignment(.leading)
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.mentalHealthAccent.opacity(0.15),
                            Color.mentalHealthWarm.opacity(0.1)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color.mentalHealthAccent.opacity(0.4), lineWidth: 2)
                )
                .shadow(color: .mentalHealthAccent.opacity(0.2), radius: 15, x: 0, y: 8)
        )
    }
}

// MARK: - Your Condition Card
struct YourConditionCard: View {
    @State private var selectedTab = "Today"
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                // Date
                VStack(alignment: .leading, spacing: 4) {
                    Text("15")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.mentalHealthPrimary)
                    Text("Sept")
                        .font(.subheadline)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                Spacer()
                
                // Tabs
                HStack(spacing: 0) {
                    TabButton(title: "Today", isSelected: selectedTab == "Today") {
                        selectedTab = "Today"
                    }
                    TabButton(title: "Yesterday", isSelected: selectedTab == "Yesterday") {
                        selectedTab = "Yesterday"
                    }
                }
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.mentalHealthSecondary.opacity(0.2))
                )
            }
            
            // Condition text
            Text("Today, your mental state shows signs of low energy and emotional strain. That's okay—some days are harder than others. Take a moment to pause, breathe deeply, and allow yourself to just be without judgment. You're doing better than you think.")
                .font(.body)
                .foregroundColor(.dynamicLabel)
                .multilineTextAlignment(.leading)
            
            // Need Solutions button
            Button(action: {}) {
                Text("Need Solutions?")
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
        .padding(20)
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
}

// MARK: - Tab Button
struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(isSelected ? .mentalHealthPrimary : .dynamicSecondaryLabel)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isSelected ? Color.white : Color.clear)
                )
        }
    }
}

// MARK: - Quick Actions Section
struct QuickActionsSection: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Quick Actions")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.dynamicLabel)
                Spacer()
            }
            
            VStack(spacing: 12) {
                // How are you feeling today?
                QuickActionRow(
                    title: "How are you feeling today?",
                    buttonTitle: "Speak",
                    icon: "mic.fill",
                    color: .mentalHealthAccent
                ) {
                    // Action for mood input
                }
                
                // Make an appointment
                QuickActionRow(
                    title: "Make an appointment",
                    buttonTitle: "+",
                    icon: "plus.circle.fill",
                    color: .mentalHealthPrimary
                ) {
                    // Action for appointment
                }
            }
        }
    }
}

// MARK: - Quick Action Row
struct QuickActionRow: View {
    let title: String
    let buttonTitle: String
    let icon: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        HStack {
            Text(title)
                .font(.body)
                .foregroundColor(.dynamicLabel)
            
            Spacer()
            
            Button(action: action) {
                if buttonTitle == "+" {
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(color)
                } else {
                    Text(buttonTitle)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(color)
                        )
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.glassBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.glassBorder, lineWidth: 1)
                )
                .shadow(color: .glassShadow, radius: 8, x: 0, y: 4)
        )
    }
}

// MARK: - Progress Summary Card
struct ProgressSummaryCard: View {
    @EnvironmentObject var progressViewModel: ProgressViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your Progress")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.dynamicLabel)
                    
                    Text("Keep up the great work!")
                        .font(.subheadline)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                Spacer()
                Text(progressViewModel.streakEmoji)
                    .font(.title)
            }
            
            HStack(spacing: 24) {
                VStack(spacing: 8) {
                    Text("\(progressViewModel.overallProgress.currentStreak)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.mentalHealthPrimary)
                    Text("Day Streak")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                VStack(spacing: 8) {
                    Text("\(progressViewModel.overallProgress.totalActivities)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.mentalHealthSecondary)
                    Text("Activities")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                Spacer()
            }
            
            Text(progressViewModel.progressMessage)
                .font(.body)
                .foregroundColor(.dynamicSecondaryLabel)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)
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

// MARK: - Daily Inspiration Card
struct DailyInspirationCard: View {
    let quotes = [
        "Joy is not in things; it is in us. - Richard Wagner",
        "The joy of life comes from our encounters with new experiences. - Jon Krakauer",
        "Happiness is not something ready-made. It comes from your own actions. - Dalai Lama",
        "Find joy in everything you choose to do. - H. Jackson Brown Jr.",
        "Joy is the simplest form of gratitude. - Karl Barth"
    ]
    
    @State private var currentQuote = 0
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Daily Inspiration")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.dynamicLabel)
                Spacer()
            }
            
            VStack(spacing: 16) {
                Text(quotes[currentQuote])
                    .font(.body)
                    .italic()
                    .multilineTextAlignment(.center)
                    .foregroundColor(.dynamicLabel)
                    .padding(.horizontal, 20)
                
                Button("New Quote") {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        currentQuote = (currentQuote + 1) % quotes.count
                    }
                }
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.mentalHealthPrimary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.mentalHealthPrimary.opacity(0.1))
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
        .onAppear {
            currentQuote = Int.random(in: 0..<quotes.count)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(MoodViewModel())
        .environmentObject(JournalViewModel())
        .environmentObject(BreathingViewModel())
        .environmentObject(ProgressViewModel())
}
