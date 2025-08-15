//
//  Mood.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation
import SwiftUI

enum Mood: String, CaseIterable, Identifiable, Codable {
    case veryHappy = "very_happy"
    case happy = "happy"
    case neutral = "neutral"
    case sad = "sad"
    case verySad = "very_sad"
    case anxious = "anxious"
    case stressed = "stressed"
    case excited = "excited"
    case calm = "calm"
    case angry = "angry"
    
    var id: String { rawValue }
    
    var description: String {
        switch self {
        case .veryHappy: return "Very Happy"
        case .happy: return "Happy"
        case .neutral: return "Neutral"
        case .sad: return "Sad"
        case .verySad: return "Very Sad"
        case .anxious: return "Anxious"
        case .stressed: return "Stressed"
        case .excited: return "Excited"
        case .calm: return "Calm"
        case .angry: return "Angry"
        }
    }
    
    var iconName: String {
        switch self {
        case .veryHappy: return "face.smiling.fill"
        case .happy: return "face.smiling"
        case .neutral: return "face.smiling"
        case .sad: return "face.frown"
        case .verySad: return "face.frown.fill"
        case .anxious: return "face.dashed"
        case .stressed: return "face.dashed.fill"
        case .excited: return "star.fill"
        case .calm: return "leaf.fill"
        case .angry: return "flame.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .veryHappy: return .green
        case .happy: return .mint
        case .neutral: return .gray
        case .sad: return .blue
        case .verySad: return .indigo
        case .anxious: return .orange
        case .stressed: return .red
        case .excited: return .yellow
        case .calm: return .teal
        case .angry: return .red
        }
    }
    
    var emoji: String {
        switch self {
        case .veryHappy: return "😄"
        case .happy: return "🙂"
        case .neutral: return "😐"
        case .sad: return "😔"
        case .verySad: return "😢"
        case .anxious: return "😰"
        case .stressed: return "😤"
        case .excited: return "🤩"
        case .calm: return "😌"
        case .angry: return "😠"
        }
    }
    
    var score: Int {
        switch self {
        case .veryHappy: return 10
        case .happy: return 8
        case .neutral: return 5
        case .calm: return 6
        case .excited: return 9
        case .sad: return 3
        case .anxious: return 2
        case .stressed: return 1
        case .verySad: return 0
        case .angry: return 2
        }
    }
}
