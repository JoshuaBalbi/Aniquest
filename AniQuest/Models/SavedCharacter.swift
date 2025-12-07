//
//  SavedCharacter.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation
import FirebaseFirestore

/// A character as stored in users/{uid}/collections
struct SavedCharacter: Identifiable {
    let id: String              // Firestore document ID
    let characterId: Int
    let name: String
    let imageUrl: String
    let rarity: RarityBand
    let acquiredAt: Date?
    
    /// Anime/manga titles this character appears in (just mainTitle from /characters)
    var animeTitles: [String] = []
    
    init?(doc: QueryDocumentSnapshot) {
        let data = doc.data()
        
        guard
            let characterId = data["characterId"] as? Int,
            let name = data["name"] as? String,
            let imageUrl = data["imageUrl"] as? String,
            let rarityRaw = data["rarity"] as? String,
            let rarity = RarityBand(rawValue: rarityRaw)
        else {
            return nil
        }
        
        self.id = doc.documentID
        self.characterId = characterId
        self.name = name
        self.imageUrl = imageUrl
        self.rarity = rarity
        
        if let ts = data["acquiredAt"] as? Timestamp {
            self.acquiredAt = ts.dateValue()
        } else {
            self.acquiredAt = nil
        }
    }
}

//import Foundation
//import FirebaseFirestore
//
//struct SavedCharacter: Identifiable {
//    let id: String              // Firestore document ID
//    let characterId: Int
//    let name: String
//    let imageUrl: String
//    let rarity: RarityBand
//    let acquiredAt: Date?
//    
//    /// Anime/manga titles this character appears in (loaded from /characters)
//    var animeTitles: [String] = []
//    
//    init?(doc: QueryDocumentSnapshot) {
//        let data = doc.data()
//        
//        guard
//            let characterId = data["characterId"] as? Int,
//            let name = data["name"] as? String,
//            let imageUrl = data["imageUrl"] as? String,
//            let rarityRaw = data["rarity"] as? String,
//            let rarity = RarityBand(rawValue: rarityRaw)
//        else {
//            return nil
//        }
//        
//        self.id = doc.documentID
//        self.characterId = characterId
//        self.name = name
//        self.imageUrl = imageUrl
//        self.rarity = rarity
//        
//        if let ts = data["acquiredAt"] as? Timestamp {
//            self.acquiredAt = ts.dateValue()
//        } else {
//            self.acquiredAt = nil
//        }
//    }
//}
