//
//  WellnessProgressView.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import SwiftUI

struct WellnessProgressView: View {
    @EnvironmentObject var progressViewModel: ProgressViewModel
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 32) {
                    // Header
                    VStack(spacing: 16) {
                        HStack {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Your Wellness Journey")
                                    .font(.title2)
                                    .fontWeight(.medium)
                                    .foregroundColor(.dynamicSecondaryLabel)
                                
                                Text("Track your progress")
                                    .font(.largeTitle)
                                    .fontWeight(.bold)
                                    .foregroundColor(.dynamicLabel)
                            }
                            Spacer()
                        }
                        .padding(.top, 8)
                    }
                    
                    // Overall Progress Card
                    OverallProgressCard()
                    
                    // Progress Categories
                    VStack(spacing: 24) {
                        Text("Progress by Category")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.dynamicLabel)
                        
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                            ProgressCategoryCard(
                                title: "Mood",
                                subtitle: "Emotional well-being",
                                icon: "heart.fill",
                                color: .moodHappy,
                                progress: progressViewModel.overallProgress.moodProgress,
                                streak: progressViewModel.overallProgress.currentStreak
                            )
                            
                            ProgressCategoryCard(
                                title: "Breathing",
                                subtitle: "Mindfulness practice",
                                icon: "wind",
                                color: .breathingInhale,
                                progress: progressViewModel.overallProgress.breathingProgress,
                                streak: progressViewModel.overallProgress.breathingStreak
                            )
                            
                            ProgressCategoryCard(
                                title: "Journaling",
                                subtitle: "Self-reflection",
                                icon: "book.fill",
                                color: .joySecondary,
                                progress: progressViewModel.overallProgress.journalProgress,
                                streak: progressViewModel.overallProgress.journalStreak
                            )
                            
                            ProgressCategoryCard(
                                title: "Consistency",
                                subtitle: "Daily habits",
                                icon: "chart.line.uptrend.xyaxis",
                                color: .joyPrimary,
                                progress: progressViewModel.overallProgress.consistencyProgress,
                                streak: progressViewModel.overallProgress.currentStreak
                            )
                        }
                    }
                    
                    // Achievements
                    if !progressViewModel.achievements.isEmpty {
                        VStack(spacing: 24) {
                            Text("Achievements")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.dynamicLabel)
                            
                            LazyVStack(spacing: 16) {
                                ForEach(progressViewModel.achievements) { achievement in
                                    AchievementCard(achievement: achievement)
                                }
                            }
                        }
                    }
                    
                    Spacer(minLength: 32)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Overall Progress Card
struct OverallProgressCard: View {
    @EnvironmentObject var progressViewModel: ProgressViewModel
    
    var body: some View {
        VStack(spacing: 24) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Overall Progress")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.dynamicLabel)
                    
                    Text("Your wellness journey so far")
                        .font(.subheadline)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                Spacer()
                
                Text(progressViewModel.streakEmoji)
                    .font(.title)
            }
            
            // Progress Ring
            ZStack {
                Circle()
                    .stroke(Color.dynamicTertiaryBackground, lineWidth: 12)
                    .frame(width: 120, height: 120)
                
                Circle()
                    .trim(from: 0, to: progressViewModel.overallProgress.overallProgress)
                    .stroke(
                        LinearGradient(
                            colors: [.joyPrimary, .joySecondary],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        style: StrokeStyle(lineWidth: 12, lineCap: .round)
                    )
                    .frame(width: 120, height: 120)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut(duration: 1.0), value: progressViewModel.overallProgress.overallProgress)
                
                VStack(spacing: 4) {
                    Text("\(Int(progressViewModel.overallProgress.overallProgress * 100))%")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.joyPrimary)
                    
                    Text("Complete")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
            }
            
            // Stats Grid
            HStack(spacing: 24) {
                VStack(spacing: 8) {
                    Text("\(progressViewModel.overallProgress.currentStreak)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.joyPrimary)
                    Text("Day Streak")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                VStack(spacing: 8) {
                    Text("\(progressViewModel.overallProgress.totalActivities)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.joySecondary)
                    Text("Activities")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                VStack(spacing: 8) {
                    Text("\(progressViewModel.overallProgress.weeklyGoal)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.moodHappy)
                    Text("Weekly Goal")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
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
                .fill(Color.dynamicSecondaryBackground)
                .shadow(color: .black.opacity(0.05), radius: 12, x: 0, y: 4)
        )
    }
}

// MARK: - Progress Category Card
struct ProgressCategoryCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    let progress: Double
    let streak: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(color.opacity(0.15))
                        .frame(width: 48, height: 48)
                    
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(color)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.dynamicLabel)
                    
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                Spacer()
            }
            
            // Progress Bar
            VStack(spacing: 8) {
                HStack {
                    Text("\(Int(progress * 100))%")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(color)
                    
                    Spacer()
                    
                    Text("\(streak) day streak")
                        .font(.caption)
                        .foregroundColor(.dynamicSecondaryLabel)
                }
                
                ProgressView(value: progress)
                    .progressViewStyle(LinearProgressViewStyle(tint: color))
                    .scaleEffect(x: 1, y: 2, anchor: .center)
            }
        }
        .padding(20)
        .frame(height: 140)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.dynamicSecondaryBackground)
                .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
        )
    }
}

// MARK: - Achievement Card
struct AchievementCard: View {
    let achievement: Achievement
    
    var body: some View {
        HStack(spacing: 20) {
            ZStack {
                Circle()
                    .fill(achievement.color.opacity(0.15))
                    .frame(width: 64, height: 64)
                
                Image(systemName: achievement.iconName)
                    .font(.title2)
                    .foregroundColor(achievement.color)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(achievement.title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.dynamicLabel)
                
                Text(achievement.description)
                    .font(.subheadline)
                    .foregroundColor(.dynamicSecondaryLabel)
                    .lineLimit(2)
                
                Text("Unlocked \(achievement.dateUnlocked, style: .relative) ago")
                    .font(.caption)
                    .foregroundColor(.dynamicSecondaryLabel)
            }
            
            Spacer()
            
            Image(systemName: "trophy.fill")
                .font(.title2)
                .foregroundColor(achievement.color)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.dynamicSecondaryBackground)
                .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
        )
    }
}

#Preview {
    WellnessProgressView()
        .environmentObject(ProgressViewModel())
}
