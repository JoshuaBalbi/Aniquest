//
//  CharacterDetailResponse.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

import Foundation

// Top-level response for detailed character fetch
struct CharacterDetailResponse: Decodable {
    let data: CharacterDetailData
}

struct CharacterDetailData: Decodable {
    let Character: CharacterDetail
}

// Minimal shape with only what we actually use
struct CharacterDetail: Decodable {
    let id: Int
    let name: CharacterNameDetail
    let image: CharacterImageDetail?
    let description: String?
    let gender: String?
    let age: String?
    let dateOfBirth: CharacterBirthDate?
    let media: CharacterMediaConnection?
    
    struct CharacterNameDetail: Decodable {
        let full: String
    }
    
    struct CharacterImageDetail: Decodable {
        let large: String?
    }
    
    struct CharacterBirthDate: Decodable {
        let month: Int?
        let day: Int?
    }
    
    struct CharacterMediaConnection: Decodable {
        let edges: [CharacterMediaEdge]?
    }
    
    struct CharacterMediaEdge: Decodable {
        let node: CharacterMediaNode
    }
    
    struct CharacterMediaNode: Decodable {
        let title: CharacterMediaTitle
        let type: String?    // "ANIME" / "MANGA"
    }
    
    struct CharacterMediaTitle: Decodable {
        let english: String?
        let romaji: String?
        let native: String?
    }
}


//import Foundation
//
//// Top-level response
//struct CharacterDetailResponse: Decodable {
//    let data: CharacterDetailData
//}
//
//struct CharacterDetailData: Decodable {
//    let Character: CharacterDetail
//}
//
//// Main detailed character model
//struct CharacterDetail: Decodable {
//    let id: Int
//    let name: CharacterNameDetail
//    let image: CharacterImageDetail?
//    let description: String?
//    let gender: String?
//    let age: String?
//    let dateOfBirth: CharacterBirthDate?
//    let favourites: Int?
//    let siteUrl: String?
//    let media: CharacterMediaConnection?
//    
//    struct CharacterNameDetail: Decodable {
//        let full: String
//        let native: String?
//        let alternative: [String]?
//    }
//    
//    struct CharacterImageDetail: Decodable {
//        let large: String?
//        let medium: String?
//    }
//    
//    struct CharacterBirthDate: Decodable {
//        let year: Int?
//        let month: Int?
//        let day: Int?
//    }
//    
//    struct CharacterMediaConnection: Decodable {
//        let edges: [CharacterMediaEdge]?
//    }
//    
//    struct CharacterMediaEdge: Decodable {
//        let characterRole: String?
//        let node: CharacterMediaNode
//    }
//    
//    struct CharacterMediaNode: Decodable {
//        let title: CharacterMediaTitle
//        let type: String?    // "ANIME" or "MANGA"
//    }
//    
//    struct CharacterMediaTitle: Decodable {
//        let romaji: String?
//        let english: String?
//        let native: String?
//    }
//}
