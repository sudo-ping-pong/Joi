//
//  MoodRecord.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation

struct MoodRecord: Identifiable, Codable {
    let id = UUID()
    let date: Date
    let mood: Mood
    let notes: String?
    let activities: [String]
    let intensity: Int // 1-10 scale
    
    init(mood: Mood, notes: String? = nil, activities: [String] = [], intensity: Int = 5) {
        self.date = Date()
        self.mood = mood
        self.notes = notes
        self.activities = activities
        self.intensity = max(1, min(10, intensity))
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    
    var shortDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter.string(from: date)
    }
    
    var timeOnly: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    
    var isToday: Bool {
        Calendar.current.isDateInToday(date)
    }
    
    var isYesterday: Bool {
        Calendar.current.isDateInYesterday(date)
    }
}
