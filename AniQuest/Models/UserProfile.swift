//
//  UserProfile.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation

struct ScoreEntry: Codable {
    let date: String         // "yyyy-MM-dd"
    let score: Int
}

struct UserProfile: Identifiable, Codable {
    var id: String
    let email: String
    let username: String
    let scores: [ScoreEntry]     // 👈 history as (date, score)
    let collections: [String]    // future use
}

