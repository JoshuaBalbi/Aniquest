//
//  AniListCharacter+Extensions.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

import SwiftUI

extension AniListCharacter {
    var rarityLabel: String {
        switch rarity {
        case .commonLow:  return "Common (Low)"
        case .commonMid:  return "Common (Mid)"
        case .commonHigh: return "Common (High)"
        case .rareMid:    return "Rare (Mid)"
        case .rareHigh:   return "Rare (High)"
        case .legendary:  return "Legendary"
        case .none:       return "None"
        }
    }
    
    var rarityColor: Color {
        switch rarity {
        case .commonLow:  return .gray
        case .commonMid:  return .blue
        case .commonHigh: return .teal
        case .rareMid:    return .purple
        case .rareHigh:   return .pink
        case .legendary:  return .yellow
        case .none:       return .clear
        }
    }
}

