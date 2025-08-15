//
//  SharedTypes.swift
//  Joi
//
//  Created by Syed on 8/15/25.
//

import Foundation

// MARK: - Shared Types

enum Timeframe: String, CaseIterable {
    case week = "Week"
    case month = "Month"
    case threeMonths = "3 Months"
    
    var displayName: String {
        return self.rawValue
    }
    
    var days: Int {
        switch self {
        case .week: return 7
        case .month: return 30
        case .threeMonths: return 90
        }
    }
}
