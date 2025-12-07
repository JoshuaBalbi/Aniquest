//
//  CharacterRecord.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation
import FirebaseFirestore

/// Firestore representation of a character in /characters/{id}
struct CharacterRecord {
    let characterId: Int
    let nameFull: String
    let imageLarge: String?
    let mainTitle: String?
    let gender: String?
    let age: String?
    let birthMonth: Int?
    let birthDay: Int?
    let description: String?
    
    init?(snapshot: DocumentSnapshot) {
        guard let data = snapshot.data(),
              let characterId = data["characterId"] as? Int,
              let nameFull = data["nameFull"] as? String else {
            return nil
        }
        
        self.characterId = characterId
        self.nameFull = nameFull
        self.imageLarge = data["imageLarge"] as? String
        self.mainTitle  = data["mainTitle"] as? String
        self.gender     = data["gender"] as? String
        self.age        = data["age"] as? String
        self.birthMonth = data["birthMonth"] as? Int
        self.birthDay   = data["birthDay"] as? Int
        self.description = data["description"] as? String
    }
}
