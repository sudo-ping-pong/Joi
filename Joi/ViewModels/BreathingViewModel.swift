//
//  BreathingViewModel.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class BreathingViewModel: ObservableObject {
    @Published var currentSession: BreathingSession?
    @Published var sessionHistory: [BreathingSession] = []
    @Published var isSessionActive = false
    @Published var currentPhase: BreathingPhase = .inhale
    @Published var timeRemaining: TimeInterval = 0
    @Published var totalSessionTime: TimeInterval = 0
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private var timer: Timer?
    private var cancellables = Set<AnyCancellable>()
    
    enum BreathingPhase: String, CaseIterable {
        case inhale = "Inhale"
        case hold = "Hold"
        case exhale = "Exhale"
        case rest = "Rest"
        
        var instruction: String {
            switch self {
            case .inhale: return "Breathe in slowly"
            case .hold: return "Hold your breath"
            case .exhale: return "Breathe out gently"
            case .rest: return "Relax and rest"
            }
        }
        
        var color: Color {
            switch self {
            case .inhale: return .blue
            case .hold: return .purple
            case .exhale: return .green
            case .rest: return .orange
            }
        }
    }
    
    init() {
        // Load sample data synchronously for immediate display
        loadSampleData()
        
        // Load actual data asynchronously
        Task {
            await loadSessionHistory()
        }
    }
    
    // MARK: - Public Methods
    
    func startSession(type: BreathingSession.BreathingType) {
        guard !isSessionActive else { return }
        
        let session = BreathingSession(type: type)
        currentSession = session
        isSessionActive = true
        currentPhase = .inhale
        totalSessionTime = type.recommendedDuration
        timeRemaining = totalSessionTime
        
        startBreathingTimer()
    }
    
    func pauseSession() {
        timer?.invalidate()
        timer = nil
        isSessionActive = false
    }
    
    func resumeSession() {
        guard let session = currentSession else { return }
        isSessionActive = true
        startBreathingTimer()
    }
    
    func endSession() {
        timer?.invalidate()
        timer = nil
        
        if let session = currentSession {
            let completedSession = BreathingSession(
                type: session.type,
                duration: totalSessionTime - timeRemaining,
                completed: true
            )
            sessionHistory.insert(completedSession, at: 0)
            saveSessionHistory()
        }
        
        resetSession()
    }
    
    func addSession(type: BreathingSession.BreathingType, duration: TimeInterval, completed: Bool) {
        let session = BreathingSession(type: type, duration: duration, completed: completed)
        sessionHistory.insert(session, at: 0)
        saveSessionHistory()
    }
    
    func skipToNextPhase() {
        switch currentPhase {
        case .inhale:
            currentPhase = .hold
        case .hold:
            currentPhase = .exhale
        case .exhale:
            currentPhase = .rest
        case .rest:
            currentPhase = .inhale
        }
    }
    
    var sessionStats: SessionStats {
        let totalSessions = sessionHistory.count
        let completedSessions = sessionHistory.filter { $0.completed }.count
        let totalDuration = sessionHistory.reduce(0) { $0 + $1.duration }
        let averageDuration = totalSessions > 0 ? totalDuration / Double(totalSessions) : 0
        
        return SessionStats(
            totalSessions: totalSessions,
            completedSessions: completedSessions,
            totalDuration: totalDuration,
            averageDuration: averageDuration,
            completionRate: totalSessions > 0 ? Double(completedSessions) / Double(totalSessions) : 0
        )
    }
    
    var favoriteBreathingType: BreathingSession.BreathingType? {
        let typeCounts = Dictionary(grouping: sessionHistory, by: { $0.type })
            .mapValues { $0.count }
        return typeCounts.max(by: { $0.value < $1.value })?.key
    }
    
    // MARK: - Private Methods
    
    private func startBreathingTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.updateTimer()
        }
    }
    
    private func updateTimer() {
        guard timeRemaining > 0 else {
            endSession()
            return
        }
        
        timeRemaining -= 1
        
        // Update breathing phase based on time
        updateBreathingPhase()
    }
    
    private func updateBreathingPhase() {
        let progress = 1.0 - (timeRemaining / totalSessionTime)
        
        // Simple phase progression - you can make this more sophisticated
        if progress < 0.25 {
            currentPhase = .inhale
        } else if progress < 0.5 {
            currentPhase = .hold
        } else if progress < 0.75 {
            currentPhase = .exhale
        } else {
            currentPhase = .rest
        }
    }
    
    private func resetSession() {
        currentSession = nil
        isSessionActive = false
        currentPhase = .inhale
        timeRemaining = 0
        totalSessionTime = 0
    }
    
    func loadSessionHistory() async {
        isLoading = true
        
        // Simulate loading from storage
        await Task.sleep(500_000_000) // 0.5 seconds in nanoseconds
        loadSampleData()
        isLoading = false
    }
    
    private func saveSessionHistory() {
        // Here you would save to UserDefaults, Core Data, or remote storage
        // For now, we'll just keep it in memory
    }
    
    private func loadSampleData() {
        let calendar = Calendar.current
        let now = Date()
        
        let sessionTypes: [BreathingSession.BreathingType] = [.box, .deep, .mindful, .relaxation, .box]
        let durations: [TimeInterval] = [300, 180, 900, 600, 240]
        
        var newSessionHistory: [BreathingSession] = []
        
        for (index, type) in sessionTypes.enumerated() {
            let daysAgo = index
            if let date = calendar.date(byAdding: .day, value: -daysAgo, to: now) {
                let session = BreathingSession(
                    type: type,
                    duration: durations[index],
                    completed: true,
                    date: date
                )
                newSessionHistory.append(session)
            }
        }
        
        sessionHistory = newSessionHistory
    }
    
    private func clearError() {
        errorMessage = nil
    }
}

// MARK: - Supporting Types

struct SessionStats {
    let totalSessions: Int
    let completedSessions: Int
    let totalDuration: TimeInterval
    let averageDuration: TimeInterval
    let completionRate: Double
    
    var formattedTotalDuration: String {
        let minutes = Int(totalDuration) / 60
        let seconds = Int(totalDuration) % 60
        return "\(minutes)m \(seconds)s"
    }
    
    var formattedAverageDuration: String {
        let minutes = Int(averageDuration) / 60
        let seconds = Int(averageDuration) % 60
        return "\(minutes)m \(seconds)s"
    }
    
    var formattedCompletionRate: String {
        return String(format: "%.1f%%", completionRate * 100)
    }
}
