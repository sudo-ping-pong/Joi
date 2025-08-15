//
//  BreathingSession.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation
import SwiftUI

struct BreathingSession: Identifiable, Codable {
    let id = UUID()
    let date: Date
    let duration: TimeInterval
    let type: BreathingType
    let completed: Bool
    
    var shortDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
    
    init(type: BreathingType, duration: TimeInterval = 0, completed: Bool = false, date: Date = Date()) {
        self.date = date
        self.type = type
        self.duration = duration
        self.completed = completed
    }
    
    enum BreathingType: String, CaseIterable, Codable {
        case box = "box"
        case fourSevenEight = "4-7-8"
        case deep = "deep"
        case mindful = "mindful"
        case relaxation = "relaxation"
        
        var description: String {
            switch self {
            case .box: return "Box Breathing"
            case .fourSevenEight: return "4-7-8 Breathing"
            case .deep: return "Deep Breathing"
            case .mindful: return "Mindful Breathing"
            case .relaxation: return "Relaxation Breathing"
            }
        }
        
        var instruction: String {
            switch self {
            case .box: return "Inhale for 4, hold for 4, exhale for 4, hold for 4"
            case .fourSevenEight: return "Inhale for 4, hold for 7, exhale for 8"
            case .deep: return "Slow, deep breaths from your diaphragm"
            case .mindful: return "Focus on the natural rhythm of your breath"
            case .relaxation: return "Gentle, calming breaths to reduce stress"
            }
        }
        
        var recommendedDuration: TimeInterval {
            switch self {
            case .box: return 300 // 5 minutes
            case .fourSevenEight: return 600 // 10 minutes
            case .deep: return 180 // 3 minutes
            case .mindful: return 900 // 15 minutes
            case .relaxation: return 600 // 10 minutes
            }
        }
        
        var color: Color {
            switch self {
            case .box: return .blue
            case .fourSevenEight: return .purple
            case .deep: return .green
            case .mindful: return .teal
            case .relaxation: return .orange
            }
        }
    }
}
