//
//  ProgressViewModel.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class ProgressViewModel: ObservableObject {
    @Published var overallProgress: OverallProgress = .empty
    @Published var moodProgress: MoodProgress = .empty
    @Published var breathingProgress: BreathingProgress = .empty
    @Published var journalProgress: JournalProgress = .empty
    @Published var achievements: [Achievement] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedTimeframe: Timeframe = .month
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Load sample data synchronously for immediate display
        loadSampleData()
        
        // Load actual data asynchronously
        Task {
            await loadProgressData()
        }
    }
    
    // MARK: - Public Methods
    
    func refreshProgress() async {
        await loadProgressData()
    }
    
    func updateProgress(
        moodRecords: [MoodRecord],
        breathingSessions: [BreathingSession],
        journalEntries: [JournalEntry]
    ) {
        calculateOverallProgress(
            moodRecords: moodRecords,
            breathingSessions: breathingSessions,
            journalEntries: journalEntries
        )
    }
    
    var streakEmoji: String {
        if overallProgress.currentStreak >= 7 {
            return "🔥"
        } else if overallProgress.currentStreak >= 3 {
            return "💪"
        } else if overallProgress.currentStreak >= 1 {
            return "✨"
        } else {
            return "🌱"
        }
    }
    
    var progressMessage: String {
        if overallProgress.currentStreak >= 7 {
            return "Amazing! You're on fire! 🔥"
        } else if overallProgress.currentStreak >= 3 {
            return "Great job! Keep up the momentum! 💪"
        } else if overallProgress.currentStreak >= 1 {
            return "Good start! Every day counts! ✨"
        } else {
            return "Ready to begin your wellness journey? 🌱"
        }
    }
    
    // MARK: - Private Methods
    
    func loadProgressData() async {
        isLoading = true
        
        // Simulate loading from storage
        await Task.sleep(500_000_000) // 0.5 seconds in nanoseconds
        loadSampleData()
        isLoading = false
    }
    
    private func loadSampleData() {
        // Sample data for demonstration
        let sampleMoodRecords = createSampleMoodRecords()
        let sampleBreathingSessions = createSampleBreathingSessions()
        let sampleJournalEntries = createSampleJournalEntries()
        
        calculateOverallProgress(
            moodRecords: sampleMoodRecords,
            breathingSessions: sampleBreathingSessions,
            journalEntries: sampleJournalEntries
        )
        
        // Load sample achievements
        loadSampleAchievements()
    }
    
    private func loadSampleAchievements() {
        achievements = [
            Achievement(
                title: "First Steps",
                description: "Complete your first wellness activity",
                iconName: "star.fill",
                color: .joyPrimary,
                dateUnlocked: Date().addingTimeInterval(-86400), // 1 day ago
                category: .consistency
            ),
            Achievement(
                title: "Mood Tracker",
                description: "Track your mood for 3 consecutive days",
                iconName: "heart.fill",
                color: .moodHappy,
                dateUnlocked: Date().addingTimeInterval(-172800), // 2 days ago
                category: .mood
            ),
            Achievement(
                title: "Breathing Master",
                description: "Complete 5 breathing sessions",
                iconName: "wind",
                color: .breathingInhale,
                dateUnlocked: Date().addingTimeInterval(-259200), // 3 days ago
                category: .breathing
            )
        ]
    }
    
    private func createSampleMoodRecords() -> [MoodRecord] {
        let calendar = Calendar.current
        let now = Date()
        
        return [
            MoodRecord(mood: .happy, notes: "Great day!", activities: ["Exercise"], intensity: 8),
            MoodRecord(mood: .calm, notes: "Peaceful evening", activities: ["Meditation"], intensity: 7),
            MoodRecord(mood: .excited, notes: "New opportunity", activities: ["Work"], intensity: 9),
            MoodRecord(mood: .neutral, notes: "Regular day", activities: [], intensity: 5),
            MoodRecord(mood: .happy, notes: "Good conversation", activities: ["Social"], intensity: 7)
        ].enumerated().map { index, record in
            if let date = calendar.date(byAdding: .day, value: -index, to: now) {
                return MoodRecord(
                    mood: record.mood,
                    notes: record.notes,
                    activities: record.activities,
                    intensity: record.intensity
                )
            }
            return record
        }
    }
    
    private func createSampleBreathingSessions() -> [BreathingSession] {
        let calendar = Calendar.current
        let now = Date()
        
        return [
            BreathingSession(type: .box, duration: 300, completed: true),
            BreathingSession(type: .deep, duration: 180, completed: true),
            BreathingSession(type: .mindful, duration: 900, completed: true),
            BreathingSession(type: .relaxation, duration: 600, completed: true)
        ].enumerated().map { index, session in
            if let date = calendar.date(byAdding: .day, value: -index, to: now) {
                return BreathingSession(
                    type: session.type,
                    duration: session.duration,
                    completed: session.completed
                )
            }
            return session
        }
    }
    
    private func createSampleJournalEntries() -> [JournalEntry] {
        let calendar = Calendar.current
        let now = Date()
        
        return [
            JournalEntry(mood: .happy, content: "Amazing day!", title: "Great Day", tags: ["Joy"]),
            JournalEntry(mood: .calm, content: "Peaceful thoughts", title: "Reflection", tags: ["Peace"]),
            JournalEntry(mood: .excited, content: "New beginnings", title: "Opportunity", tags: ["Growth"])
        ].enumerated().map { index, entry in
            if let date = calendar.date(byAdding: .day, value: -index, to: now) {
                return JournalEntry(
                    mood: entry.mood,
                    content: entry.content,
                    title: entry.title,
                    tags: entry.tags
                )
            }
            return entry
        }
    }
    
    private func calculateOverallProgress(
        moodRecords: [MoodRecord],
        breathingSessions: [BreathingSession],
        journalEntries: [JournalEntry]
    ) {
        // Calculate mood progress
        let totalMoodEntries = moodRecords.count
        let averageMood = moodRecords.isEmpty ? 0 : moodRecords.map { $0.mood.score }.reduce(0, +) / moodRecords.count
        let moodStreak = calculateMoodStreak(from: moodRecords)
        
        moodProgress = MoodProgress(
            totalEntries: totalMoodEntries,
            averageMood: averageMood,
            currentStreak: moodStreak,
            moodDistribution: getMoodDistribution(from: moodRecords)
        )
        
        // Calculate breathing progress
        let totalBreathingSessions = breathingSessions.count
        let completedSessions = breathingSessions.filter { $0.completed }.count
        let totalBreathingTime = breathingSessions.reduce(0) { $0 + $1.duration }
        
        breathingProgress = BreathingProgress(
            totalSessions: totalBreathingSessions,
            completedSessions: completedSessions,
            totalTime: totalBreathingTime,
            completionRate: totalBreathingSessions > 0 ? Double(completedSessions) / Double(totalBreathingSessions) : 0
        )
        
        // Calculate journal progress
        let totalJournalEntries = journalEntries.count
        let journalStreak = calculateJournalStreak(from: journalEntries)
        let totalWords = journalEntries.reduce(0) { $0 + $1.content.split(separator: " ").count }
        
        journalProgress = JournalProgress(
            totalEntries: totalJournalEntries,
            currentStreak: journalStreak,
            totalWords: totalWords,
            averageWordsPerEntry: totalJournalEntries > 0 ? totalWords / totalJournalEntries : 0
        )
        
        // Calculate overall progress
        let overallStreak = min(moodStreak, journalStreak)
        let totalActivities = totalMoodEntries + totalBreathingSessions + totalJournalEntries
        
        // Calculate progress percentages
        let moodProgressValue = totalMoodEntries > 0 ? min(Double(moodStreak) / 7.0, 1.0) : 0.0
        let breathingProgressValue = totalBreathingSessions > 0 ? min(Double(breathingSessions.count) / 7.0, 1.0) : 0.0
        let journalProgressValue = totalJournalEntries > 0 ? min(Double(journalStreak) / 7.0, 1.0) : 0.0
        let consistencyProgressValue = totalActivities > 0 ? min(Double(overallStreak) / 7.0, 1.0) : 0.0
        let overallProgressValue = (moodProgressValue + breathingProgressValue + journalProgressValue + consistencyProgressValue) / 4.0
        
        overallProgress = OverallProgress(
            totalActivities: totalActivities,
            currentStreak: overallStreak,
            averageMood: averageMood,
            totalBreathingTime: totalBreathingTime,
            totalJournalWords: totalWords,
            lastActivityDate: getLastActivityDate(
                moodRecords: moodRecords,
                breathingSessions: breathingSessions,
                journalEntries: journalEntries
            ),
            moodProgress: moodProgressValue,
            breathingProgress: breathingProgressValue,
            journalProgress: journalProgressValue,
            consistencyProgress: consistencyProgressValue,
            overallProgress: overallProgressValue,
            breathingStreak: breathingSessions.count,
            journalStreak: journalStreak,
            weeklyGoal: 7
        )
    }
    
    private func calculateMoodStreak(from records: [MoodRecord]) -> Int {
        var streak = 0
        let calendar = Calendar.current
        let now = Date()
        
        for i in 0..<records.count {
            if let date = calendar.date(byAdding: .day, value: -i, to: now) {
                if records.contains(where: { calendar.isDate($0.date, inSameDayAs: date) }) {
                    streak += 1
                } else {
                    break
                }
            }
        }
        
        return streak
    }
    
    private func calculateJournalStreak(from entries: [JournalEntry]) -> Int {
        var streak = 0
        let calendar = Calendar.current
        let now = Date()
        
        for i in 0..<entries.count {
            if let date = calendar.date(byAdding: .day, value: -i, to: now) {
                if entries.contains(where: { calendar.isDate($0.date, inSameDayAs: date) }) {
                    streak += 1
                } else {
                    break
                }
            }
        }
        
        return streak
    }
    
    private func getMoodDistribution(from records: [MoodRecord]) -> [Mood: Int] {
        return Dictionary(grouping: records, by: { $0.mood })
            .mapValues { $0.count }
    }
    
    private func getLastActivityDate(
        moodRecords: [MoodRecord],
        breathingSessions: [BreathingSession],
        journalEntries: [JournalEntry]
    ) -> Date? {
        let allDates = [
            moodRecords.map { $0.date },
            breathingSessions.map { $0.date },
            journalEntries.map { $0.date }
        ].flatMap { $0 }
        
        return allDates.max()
    }
    
    private func clearError() {
        errorMessage = nil
    }
}

// MARK: - Supporting Types

struct OverallProgress {
    let totalActivities: Int
    let currentStreak: Int
    let averageMood: Int
    let totalBreathingTime: TimeInterval
    let totalJournalWords: Int
    let lastActivityDate: Date?
    
    // Progress percentages
    let moodProgress: Double
    let breathingProgress: Double
    let journalProgress: Double
    let consistencyProgress: Double
    let overallProgress: Double
    
    // Additional properties
    let breathingStreak: Int
    let journalStreak: Int
    let weeklyGoal: Int
    
    static var empty: OverallProgress {
        OverallProgress(
            totalActivities: 0,
            currentStreak: 0,
            averageMood: 0,
            totalBreathingTime: 0,
            totalJournalWords: 0,
            lastActivityDate: nil,
            moodProgress: 0.0,
            breathingProgress: 0.0,
            journalProgress: 0.0,
            consistencyProgress: 0.0,
            overallProgress: 0.0,
            breathingStreak: 0,
            journalStreak: 0,
            weeklyGoal: 0
        )
    }
}

// MARK: - Achievement Model
struct Achievement: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let iconName: String
    let color: Color
    let dateUnlocked: Date
    let category: AchievementCategory
    
    enum AchievementCategory {
        case mood, breathing, journal, consistency, streak
    }
}

struct MoodProgress {
    let totalEntries: Int
    let averageMood: Int
    let currentStreak: Int
    let moodDistribution: [Mood: Int]
    
    static var empty: MoodProgress {
        MoodProgress(
            totalEntries: 0,
            averageMood: 0,
            currentStreak: 0,
            moodDistribution: [:]
        )
    }
}

struct BreathingProgress {
    let totalSessions: Int
    let completedSessions: Int
    let totalTime: TimeInterval
    let completionRate: Double
    
    static var empty: BreathingProgress {
        BreathingProgress(
            totalSessions: 0,
            completedSessions: 0,
            totalTime: 0,
            completionRate: 0
        )
    }
    
    var formattedTotalTime: String {
        let minutes = Int(totalTime) / 60
        let seconds = Int(totalTime) % 60
        return "\(minutes)m \(seconds)s"
    }
    
    var formattedCompletionRate: String {
        return String(format: "%.1f%%", completionRate * 100)
    }
}

struct JournalProgress {
    let totalEntries: Int
    let currentStreak: Int
    let totalWords: Int
    let averageWordsPerEntry: Int
    
    static var empty: JournalProgress {
        JournalProgress(
            totalEntries: 0,
            currentStreak: 0,
            totalWords: 0,
            averageWordsPerEntry: 0
        )
    }
}
