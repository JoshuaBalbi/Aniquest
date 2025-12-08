//
//  RarityBand.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation

enum RarityBand: String, Codable {
    case none
    case commonLow
    case commonMid
    case commonHigh
    case rareMid
    case rareHigh
    case legendary
}

func rarityForScore(_ score: Int) -> RarityBand {
    if score <= 0 { return .none }
    
    let roll = Double.random(in: 0...1)
    
    switch score {
    case 1...2:
        if roll < 0.50 { return .commonLow }
        else if roll < 0.85 { return .commonMid }
        else { return .commonHigh }
        
    case 3...4:
        if roll < 0.25 { return .commonLow }
        else if roll < 0.75 { return .commonMid }
        else { return .commonHigh }
        
    case 5...6:
        if roll < 0.25 { return .commonMid }
        else if roll < 0.75 { return .commonHigh }
        else { return .rareMid }
        
    case 7...8:
        if roll < 0.25 { return .commonHigh }
        else if roll < 0.75 { return .rareMid }
        else { return .rareHigh }
        
    case 9:
        if roll < 0.30 { return .rareMid }
        else if roll < 0.90 { return .rareHigh }
        else { return .legendary }
        
    case 10:
        if roll < 0.25 { return .rareMid }
        else if roll < 0.75 { return .rareHigh }
        else { return .legendary }
        
    default:
        return .none
    }
}


