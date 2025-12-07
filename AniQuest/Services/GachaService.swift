//
//  GachaService.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation

struct PageRange {
    let min: Int
    let max: Int
}

func pageRange(for rarity: RarityBand) -> PageRange? {
    switch rarity {
    case .legendary:  return PageRange(min: 1, max: 10)
    case .rareHigh:   return PageRange(min: 11, max: 40)
    case .rareMid:    return PageRange(min: 41, max: 100)
    case .commonHigh: return PageRange(min: 101, max: 200)
    case .commonMid:  return PageRange(min: 201, max: 400)
    case .commonLow:  return PageRange(min: 401, max: 800)
    case .none:       return nil
    }
}

class GachaService {
    static let shared = GachaService()
    private init() {}
    
    private let endpoint = URL(string: "https://graphql.anilist.co")!
    
    // Used for gacha (by popularity/favourites)
    private let characterQuery = """
    query ($page: Int, $perPage: Int) {
      Page(page: $page, perPage: $perPage) {
        characters(sort: FAVOURITES_DESC) {
          id
          name { full }
          image { large }
        }
      }
    }
    """
    
    // Used for detailed info when saving into /characters
    private let characterDetailQuery = """
    query ($id: Int) {
      Character(id: $id) {
        id
        name {
          full
        }
        image {
          large
        }
        description
        gender
        age
        dateOfBirth {
          month
          day
        }
        media(page: 1, perPage: 10) {
          edges {
            node {
              title {
                english
                romaji
                native
              }
              type
            }
          }
        }
      }
    }
    """
    
    // MARK: - Public API
    
    // MAIN FUNCTION – used when rolling a reward
    func fetchRandomCharacter(for score: Int) async throws -> AniListCharacter? {
        let rarity = rarityForScore(score)
        guard rarity != .none,
              let range = pageRange(for: rarity) else {
            return nil
        }
        
        let page = Int.random(in: range.min...range.max)
        let characters = try await fetchCharacters(page: page, perPage: 50)
        
        guard let dto = characters.randomElement(),
              let url = URL(string: dto.image.large) else {
            return nil
        }
        
        return AniListCharacter(
            id: dto.id,
            name: dto.name.full,
            imageURL: url,
            rarity: rarity
        )
    }
    
    // Detailed info for saving into /characters/{id}
    func fetchCharacterDetail(id: Int) async throws -> CharacterDetail {
        var request = URLRequest(url: endpoint)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: Any] = [
            "query": characterDetailQuery,
            "variables": [
                "id": id
            ]
        ]
        
        request.httpBody = try JSONSerialization.data(withJSONObject: body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        if let http = response as? HTTPURLResponse, http.statusCode != 200 {
            let bodyString = String(data: data, encoding: .utf8) ?? ""
            throw NSError(
                domain: "AniListError",
                code: http.statusCode,
                userInfo: [NSLocalizedDescriptionKey: "AniList error \(http.statusCode): \(bodyString)"]
            )
        }
        
        let decoded = try JSONDecoder().decode(CharacterDetailResponse.self, from: data)
        return decoded.data.Character
    }
    
    // MARK: - Internal helpers
    
    private func fetchCharacters(page: Int, perPage: Int) async throws -> [AniListCharacterDTO] {
        var request = URLRequest(url: endpoint)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: Any] = [
            "query": characterQuery,
            "variables": [
                "page": page,
                "perPage": perPage
            ]
        ]
        
        request.httpBody = try JSONSerialization.data(withJSONObject: body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        if let http = response as? HTTPURLResponse, http.statusCode != 200 {
            throw NSError(
                domain: "AniListError",
                code: http.statusCode,
                userInfo: [NSLocalizedDescriptionKey: "AniList error \(http.statusCode)"]
            )
        }
        
        let decoded = try JSONDecoder().decode(AniListResponse.self, from: data)
        return decoded.data.Page.characters
    }
}


//import Foundation
//
//struct PageRange {
//    let min: Int
//    let max: Int
//}
//
//func pageRange(for rarity: RarityBand) -> PageRange? {
//    switch rarity {
//    case .legendary: return PageRange(min: 1, max: 10)
//    case .rareHigh:  return PageRange(min: 11, max: 40)
//    case .rareMid:   return PageRange(min: 41, max: 100)
//    case .commonHigh:return PageRange(min: 101, max: 200)
//    case .commonMid: return PageRange(min: 201, max: 400)
//    case .commonLow: return PageRange(min: 401, max: 800)
//    case .none: return nil
//    }
//}
//
//class GachaService {
//    static let shared = GachaService()
//    private init() {}
//    
//    private let endpoint = URL(string: "https://graphql.anilist.co")!
//    
//    private let characterQuery = """
//    query ($page: Int, $perPage: Int) {
//      Page(page: $page, perPage: $perPage) {
//        characters(sort: FAVOURITES_DESC) {
//          id
//          name { full }
//          image { large }
//        }
//      }
//    }
//    """
//    
//    private let characterDetailQuery = """
//    query ($id: Int) {
//      Character(id: $id) {
//        id
//        name {
//          full
//          native
//          alternative
//        }
//        image {
//          large
//          medium
//        }
//        description
//        gender
//        age
//        dateOfBirth {
//          year
//          month
//          day
//        }
//        favourites
//        siteUrl
//        media(page: 1, perPage: 10) {
//          edges {
//            characterRole
//            node {
//              title {
//                romaji
//                english
//                native
//              }
//              type
//            }
//          }
//        }
//      }
//    }
//    """
//
//
//    
//    // MAIN FUNCTION
//    func fetchRandomCharacter(for score: Int) async throws -> AniListCharacter? {
//        let rarity = rarityForScore(score)
//        guard rarity != .none,
//              let range = pageRange(for: rarity) else {
//            return nil
//        }
//        
//        let page = Int.random(in: range.min...range.max)
//        let characters = try await fetchCharacters(page: page, perPage: 50)
//        
//        guard let dto = characters.randomElement(),
//              let url = URL(string: dto.image.large) else {
//            return nil
//        }
//        
//        return AniListCharacter(
//            id: dto.id,
//            name: dto.name.full,
//            imageURL: url,
//            rarity: rarity
//        )
//    }
//    
//    private func fetchCharacters(page: Int, perPage: Int) async throws -> [AniListCharacterDTO] {
//        var request = URLRequest(url: endpoint)
//        request.httpMethod = "POST"
//        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
//        
//        let body: [String: Any] = [
//            "query": characterQuery,
//            "variables": [
//                "page": page,
//                "perPage": perPage
//            ]
//        ]
//        
//        request.httpBody = try JSONSerialization.data(withJSONObject: body)
//        
//        let (data, response) = try await URLSession.shared.data(for: request)
//        
//        if let http = response as? HTTPURLResponse, http.statusCode != 200 {
//            throw NSError(domain: "AniListError",
//                          code: http.statusCode,
//                          userInfo: [NSLocalizedDescriptionKey: "AniList error \(http.statusCode)"])
//        }
//        
//        let decoded = try JSONDecoder().decode(AniListResponse.self, from: data)
//        return decoded.data.Page.characters
//    }
//    
//    // New: fetch full character details by AniList ID
//    func fetchCharacterDetail(id: Int) async throws -> CharacterDetail {
//        var request = URLRequest(url: endpoint)
//        request.httpMethod = "POST"
//        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
//        
//        let body: [String: Any] = [
//            "query": characterDetailQuery,
//            "variables": [
//                "id": id
//            ]
//        ]
//        
//        request.httpBody = try JSONSerialization.data(withJSONObject: body)
//        
//        let (data, response) = try await URLSession.shared.data(for: request)
//        
//        if let http = response as? HTTPURLResponse, http.statusCode != 200 {
//            let bodyString = String(data: data, encoding: .utf8) ?? ""
//            throw NSError(domain: "AniListError",
//                          code: http.statusCode,
//                          userInfo: [NSLocalizedDescriptionKey: "AniList error \(http.statusCode): \(bodyString)"])
//        }
//        
//        let decoded = try JSONDecoder().decode(CharacterDetailResponse.self, from: data)
//        return decoded.data.Character
//    }
//}
