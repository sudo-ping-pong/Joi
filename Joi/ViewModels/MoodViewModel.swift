//
//  MoodViewModel.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class MoodViewModel: ObservableObject {
    @Published var currentMood: Mood = .neutral
    @Published var moodHistory: [MoodRecord] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    var moodInsights: [String] {
        guard !moodHistory.isEmpty else { return [] }
        
        var insights: [String] = []
        
        // Get insights for the current week
        let weekInsights = getMoodInsights(for: .week)
        
        if weekInsights.totalEntries > 0 {
            if weekInsights.currentStreak >= 3 {
                insights.append("Great job! You've tracked your mood for \(weekInsights.currentStreak) consecutive days.")
            }
            
            if let mostCommon = weekInsights.mostCommonMood {
                insights.append("Your most common mood this week was \(mostCommon.description.lowercased()).")
            }
            
            if weekInsights.averageMood >= 7 {
                insights.append("Your average mood score is quite positive this week!")
            } else if weekInsights.averageMood <= 4 {
                insights.append("Consider trying some mood-lifting activities this week.")
            }
            
            if weekInsights.totalEntries >= 5 {
                insights.append("You're doing great with consistent mood tracking!")
            }
        }
        
        return insights.isEmpty ? ["Start tracking your mood to see insights here!"] : insights
    }
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Load sample data synchronously for immediate display
        loadSampleData()
        
        // Load actual data asynchronously
        Task {
            await loadMoodHistory()
        }
    }
    
    // MARK: - Public Methods
    
    func updateMood(_ mood: Mood, notes: String? = nil, activities: [String] = [], intensity: Int = 5) {
        let record = MoodRecord(mood: mood, notes: notes, activities: activities, intensity: intensity)
        
        currentMood = mood
        moodHistory.insert(record, at: 0)
        
        saveMoodHistory()
        clearError()
    }
    
    func getMoodTrend(for timeframe: Timeframe) -> [MoodRecord] {
        let calendar = Calendar.current
        let now = Date()
        let startDate = calendar.date(byAdding: .day, value: -timeframe.days, to: now) ?? now
        
        return moodHistory.filter { record in
            record.date >= startDate && record.date <= now
        }.sorted { $0.date > $1.date }
    }
    
    func getMoodInsights(for timeframe: Timeframe) -> MoodInsights {
        let records = getMoodTrend(for: timeframe)
        
        guard !records.isEmpty else {
            return MoodInsights.empty
        }
        
        let averageMood = records.map { $0.mood.score }.reduce(0, +) / records.count
        let mostCommonMood = getMostCommonMood(from: records)
        let currentStreak = calculateCurrentStreak()
        let moodDistribution = getMoodDistribution(from: records)
        
        return MoodInsights(
            averageMood: averageMood,
            mostCommonMood: mostCommonMood,
            currentStreak: currentStreak,
            totalEntries: records.count,
            moodDistribution: moodDistribution
        )
    }
    
    // MARK: - Public Methods
    
    func loadMoodHistory() async {
        isLoading = true
        
        // Simulate loading from storage
        await Task.sleep(500_000_000) // 0.5 seconds in nanoseconds
        loadSampleData()
        isLoading = false
    }
    
    private func saveMoodHistory() {
        // Here you would save to UserDefaults, Core Data, or remote storage
        // For now, we'll just keep it in memory
    }
    
    private func loadSampleData() {
        let calendar = Calendar.current
        let now = Date()
        
        moodHistory = [
            MoodRecord(mood: .happy, notes: "Had a great workout!", activities: ["Exercise"], intensity: 8),
            MoodRecord(mood: .stressed, notes: "Work deadline approaching", activities: ["Work"], intensity: 7),
            MoodRecord(mood: .calm, notes: "Evening meditation", activities: ["Hobbies"], intensity: 6),
            MoodRecord(mood: .excited, notes: "Friend's birthday party", activities: ["Social"], intensity: 9),
            MoodRecord(mood: .neutral, notes: "Regular day", activities: [], intensity: 5),
            MoodRecord(mood: .happy, notes: "Good coffee and book", activities: ["Hobbies", "Food"], intensity: 7),
            MoodRecord(mood: .anxious, notes: "Presentation tomorrow", activities: ["Work"], intensity: 6)
        ]
        
        // Add dates to make them appear in chronological order
        for (index, record) in moodHistory.enumerated() {
            let daysAgo = index
            if let date = calendar.date(byAdding: .day, value: -daysAgo, to: now) {
                moodHistory[index] = MoodRecord(
                    mood: record.mood,
                    notes: record.notes,
                    activities: record.activities,
                    intensity: record.intensity
                )
            }
        }
    }
    
    private func getMostCommonMood(from records: [MoodRecord]) -> Mood? {
        let moodCounts = Dictionary(grouping: records, by: { $0.mood })
            .mapValues { $0.count }
        return moodCounts.max(by: { $0.value < $1.value })?.key
    }
    
    private func calculateCurrentStreak() -> Int {
        var streak = 0
        let calendar = Calendar.current
        let now = Date()
        
        for i in 0..<moodHistory.count {
            if let date = calendar.date(byAdding: .day, value: -i, to: now) {
                if moodHistory.contains(where: { calendar.isDate($0.date, inSameDayAs: date) }) {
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
    
    private func clearError() {
        errorMessage = nil
    }
}

// MARK: - Supporting Types

struct MoodInsights {
    let averageMood: Int
    let mostCommonMood: Mood?
    let currentStreak: Int
    let totalEntries: Int
    let moodDistribution: [Mood: Int]
    
    static var empty: MoodInsights {
        MoodInsights(
            averageMood: 0,
            mostCommonMood: nil,
            currentStreak: 0,
            totalEntries: 0,
            moodDistribution: [:]
        )
        }
}
