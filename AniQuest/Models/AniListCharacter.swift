//
//  AniListCharacter.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation

struct AniListCharacter: Identifiable {
    let id: Int
    let name: String
    let imageURL: URL
    let rarity: RarityBand
}

// DTOs for GraphQL decoding
struct AniListResponse: Decodable {
    let data: AniListPageData
}

struct AniListPageData: Decodable {
    let Page: AniListPage
}

struct AniListPage: Decodable {
    let characters: [AniListCharacterDTO]
}

struct AniListCharacterDTO: Decodable {
    let id: Int
    let name: AniListName
    let image: AniListImage
}

struct AniListName: Decodable {
    let full: String
}

struct AniListImage: Decodable {
    let large: String
}
