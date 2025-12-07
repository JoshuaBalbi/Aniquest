//
//  RarityBand+Sort.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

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
}
