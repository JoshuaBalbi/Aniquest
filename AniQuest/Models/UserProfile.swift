//
//  UserProfile.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


//import Foundation
//
//struct ScoreEntry: Codable {
//    let date: String         // "yyyy-MM-dd"
//    let score: Int
//}
//
//struct UserProfile: Identifiable, Codable {
//    var id: String
//    let email: String
//    let username: String
//    let scores: [ScoreEntry]     // 👈 history as (date, score)
//    let collections: [String]    // future use
//    
//    // NEW – optional profile picture info
//    var profileCharacterId: Int?
//    var profileCharacterName: String?
//    var profileImageUrl: String?
//    
//    init(id: String, data: [String: Any]) {
//        self.id = id
//        self.email = data["email"] as? String ?? ""
//        self.username = data["username"] as? String ?? ""
//        
//        // scores array of {date, score}
//        if let rawScores = data["scores"] as? [[String: Any]] {
//            self.scores = rawScores.compactMap { entry in
//                guard
//                    let date = entry["date"] as? String,
//                    let score = entry["score"] as? Int
//                else { return nil }
//                return ScoreEntry(date: date, score: score)
//            }
//        } else {
//            self.scores = []
//        }
//        
//        self.collections = data["collections"] as? [String] ?? []
//        
//        self.profileCharacterId = data["profileCharacterId"] as? Int
//        self.profileCharacterName = data["profileCharacterName"] as? String
//        self.profileImageUrl = data["profileImageUrl"] as? String
//    }
//}

import Foundation

struct ScoreEntry: Codable {
    let date: String   // "yyyy-MM-dd"
    let score: Int
}

struct UserProfile: Identifiable {
    var id: String
    let email: String
    let username: String
    let scores: [ScoreEntry]
    let collections: [String]
    
    // Optional profile picture fields
    let profileCharacterId: Int?
    let profileCharacterName: String?
    let profileImageUrl: String?
    let profileRarity: String?
    
    // Convenience initializer used in your AuthViewModel right now
    init(
        id: String,
        email: String,
        username: String,
        scores: [ScoreEntry],
        collections: [String],
        profileCharacterId: Int? = nil,
        profileCharacterName: String? = nil,
        profileImageUrl: String? = nil,
        profileRarity: String? = nil
    ) {
        self.id = id
        self.email = email
        self.username = username
        self.scores = scores
        self.collections = collections
        self.profileCharacterId = profileCharacterId
        self.profileCharacterName = profileCharacterName
        self.profileImageUrl = profileImageUrl
        self.profileRarity = profileRarity
    }
    
    // Initializer used by reloadCurrentUser(id:data:)
    init(id: String, data: [String: Any]) {
        self.id = id
        self.email = data["email"] as? String ?? ""
        self.username = data["username"] as? String ?? ""
        
        if let rawScores = data["scores"] as? [[String: Any]] {
            self.scores = rawScores.compactMap { dict in
                guard let date = dict["date"] as? String,
                      let score = dict["score"] as? Int else { return nil }
                return ScoreEntry(date: date, score: score)
            }
        } else {
            self.scores = []
        }
        
        self.collections = data["collections"] as? [String] ?? []
        
        self.profileCharacterId = data["profileCharacterId"] as? Int
        self.profileCharacterName = data["profileCharacterName"] as? String
        self.profileImageUrl = data["profileImageUrl"] as? String
        self.profileRarity = data["profileRarity"] as? String
    }
}
