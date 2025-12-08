//
//  RarityBand+Sort.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

import SwiftUI



import SwiftUI

extension RarityBand {
    /// Higher = rarer for sorting
    var sortRank: Int {
        switch self {
        case .legendary:  return 5
        case .rareHigh:   return 4
        case .rareMid:    return 3
        case .commonHigh: return 2
        case .commonMid:  return 1
        case .commonLow:  return 0
        case .none:       return -1
        }
    }
    
    /// Nice display name if you need it
    var displayName: String {
        switch self {
        case .legendary:  return "Legendary"
        case .rareHigh:   return "Rare (High)"
        case .rareMid:    return "Rare (Mid)"
        case .commonHigh: return "Common (High)"
        case .commonMid:  return "Common (Mid)"
        case .commonLow:  return "Common (Low)"
        case .none:       return "None"
        }
    }
    
    /// Initialize from a Firestore string like "rareHigh", "legendary", etc.
    init(from string: String) {
        switch string.lowercased() {
        case "legendary":
            self = .legendary
        case "rarehigh":
            self = .rareHigh
        case "raremid":
            self = .rareMid
        case "commonhigh":
            self = .commonHigh
        case "commonmid":
            self = .commonMid
        case "commonlow":
            self = .commonLow
        default:
            self = .none
        }
    }
    
    /// Color associated with each rarity band (used for borders, etc.)
    var color: Color {
        switch self {
        case .legendary:  return Color.yellow
        case .rareHigh:   return Color.purple
        case .rareMid:    return Color.blue
        case .commonHigh: return Color.green
        case .commonMid:  return Color.gray
        case .commonLow:  return Color.gray.opacity(0.5)
        case .none:       return Color.clear
        }
    }
}

