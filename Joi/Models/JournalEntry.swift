//
//  JournalEntry.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation

struct JournalEntry: Identifiable, Codable {
    let id = UUID()
    let date: Date
    let mood: Mood
    let content: String
    let tags: [String]
    let title: String?
    
    init(mood: Mood, content: String, title: String? = nil, tags: [String] = []) {
        self.date = Date()
        self.mood = mood
        self.content = content
        self.title = title
        self.tags = tags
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
}
