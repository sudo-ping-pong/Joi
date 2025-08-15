//
//  DataManager.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation
import Combine

protocol DataManagerProtocol {
    func saveMoodRecords(_ records: [MoodRecord]) async throws
    func loadMoodRecords() async throws -> [MoodRecord]
    func saveBreathingSessions(_ sessions: [BreathingSession]) async throws
    func loadBreathingSessions() async throws -> [BreathingSession]
    func saveJournalEntries(_ entries: [JournalEntry]) async throws
    func loadJournalEntries() async throws -> [JournalEntry]
    func clearAllData() async throws
}

class DataManager: DataManagerProtocol {
    static let shared = DataManager()
    
    private let userDefaults = UserDefaults.standard
    
    private enum Keys {
        static let moodRecords = "mood_records"
        static let breathingSessions = "breathing_sessions"
        static let journalEntries = "journal_entries"
        static let lastSyncDate = "last_sync_date"
    }
    
    private init() {}
    
    // MARK: - Mood Records
    
    func saveMoodRecords(_ records: [MoodRecord]) async throws {
        let data = try JSONEncoder().encode(records)
        userDefaults.set(data, forKey: Keys.moodRecords)
        userDefaults.set(Date(), forKey: Keys.lastSyncDate)
    }
    
    func loadMoodRecords() async throws -> [MoodRecord] {
        guard let data = userDefaults.data(forKey: Keys.moodRecords) else {
            return []
        }
        
        let records = try JSONDecoder().decode([MoodRecord].self, from: data)
        return records.sorted { $0.date > $1.date }
    }
    
    // MARK: - Breathing Sessions
    
    func saveBreathingSessions(_ sessions: [BreathingSession]) async throws {
        let data = try JSONEncoder().encode(sessions)
        userDefaults.set(data, forKey: Keys.breathingSessions)
        userDefaults.set(Date(), forKey: Keys.lastSyncDate)
    }
    
    func loadBreathingSessions() async throws -> [BreathingSession] {
        guard let data = userDefaults.data(forKey: Keys.breathingSessions) else {
            return []
        }
        
        let sessions = try JSONDecoder().decode([BreathingSession].self, from: data)
        return sessions.sorted { $0.date > $1.date }
    }
    
    // MARK: - Journal Entries
    
    func saveJournalEntries(_ entries: [JournalEntry]) async throws {
        let data = try JSONEncoder().encode(entries)
        userDefaults.set(data, forKey: Keys.journalEntries)
        userDefaults.set(Date(), forKey: Keys.lastSyncDate)
    }
    
    func loadJournalEntries() async throws -> [JournalEntry] {
        guard let data = userDefaults.data(forKey: Keys.journalEntries) else {
            return []
        }
        
        let entries = try JSONDecoder().decode([JournalEntry].self, from: data)
        return entries.sorted { $0.date > $1.date }
    }
    
    // MARK: - Utility Methods
    
    func clearAllData() async throws {
        userDefaults.removeObject(forKey: Keys.moodRecords)
        userDefaults.removeObject(forKey: Keys.breathingSessions)
        userDefaults.removeObject(forKey: Keys.journalEntries)
        userDefaults.removeObject(forKey: Keys.lastSyncDate)
    }
    
    var lastSyncDate: Date? {
        userDefaults.object(forKey: Keys.lastSyncDate) as? Date
    }
    
    var hasData: Bool {
        userDefaults.data(forKey: Keys.moodRecords) != nil ||
        userDefaults.data(forKey: Keys.breathingSessions) != nil ||
        userDefaults.data(forKey: Keys.journalEntries) != nil
    }
}

// MARK: - Mock Data Manager for Testing

class MockDataManager: DataManagerProtocol {
    var moodRecords: [MoodRecord] = []
    var breathingSessions: [BreathingSession] = []
    var journalEntries: [JournalEntry] = []
    
    func saveMoodRecords(_ records: [MoodRecord]) async throws {
        moodRecords = records
    }
    
    func loadMoodRecords() async throws -> [MoodRecord] {
        return moodRecords
    }
    
    func saveBreathingSessions(_ sessions: [BreathingSession]) async throws {
        breathingSessions = sessions
    }
    
    func loadBreathingSessions() async throws -> [BreathingSession] {
        return breathingSessions
    }
    
    func saveJournalEntries(_ entries: [JournalEntry]) async throws {
        journalEntries = entries
    }
    
    func loadJournalEntries() async throws -> [JournalEntry] {
        return journalEntries
    }
    
    func clearAllData() async throws {
        moodRecords.removeAll()
        breathingSessions.removeAll()
        journalEntries.removeAll()
    }
}
