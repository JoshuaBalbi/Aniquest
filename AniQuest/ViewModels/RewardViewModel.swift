//
//  RewardViewModel.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation
import FirebaseFirestore

@MainActor
class RewardViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var rewardedCharacter: AniListCharacter?
    @Published var errorMessage: String?
    @Published var hasClaimedReward = false   // optional: to disable button

    private let db = Firestore.firestore()
    
    func claimReward(score: Int, userId: String) async {
        // prevent double-claim
        guard !hasClaimedReward else { return }
        
        isLoading = true
        errorMessage = nil
        
        do {
            guard let character = try await GachaService.shared.fetchRandomCharacter(for: score) else {
                errorMessage = "No reward for this score."
                isLoading = false
                return
            }
            
            // 🔹 Try to save first
            try await saveCharacter(character, userId: userId)
            
            // 🔹 Only if save succeeds, update UI state
            rewardedCharacter = character
            hasClaimedReward = true
            
        } catch {
            print("Failed to save character: \(error)")
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    private func saveCharacter(_ character: AniListCharacter, userId: String) async throws {
        // 1) Per-user acquisition history
        let data: [String: Any] = [
            "characterId": character.id,
            "name": character.name,
            "imageUrl": character.imageURL.absoluteString,
            "rarity": character.rarity.rawValue,
            "acquiredAt": Timestamp(date: Date())
        ]
        
        try await db
            .collection("users")
            .document(userId)
            .collection("collections")
            .addDocument(data: data)
        
//        // 2) Append the name into the user's collections array
//        try await db
//            .collection("users")
//            .document(userId)
//            .updateData([
//                "collections": FieldValue.arrayUnion([character.name])
//            ])
//        
        // 3) Global characters/{id} record (full detail) – from previous step
        try await upsertGlobalCharacterRecord(from: character)
    }
    
    private func upsertGlobalCharacterRecord(from base: AniListCharacter) async throws {
            let docId = String(base.id)
            let docRef = db.collection("characters").document(docId)
            
            // If already exists, don't re-fetch from AniList
            let snapshot = try await docRef.getDocument()
            if snapshot.exists { return }
            
            // Fetch full details from AniList
            let detail = try await GachaService.shared.fetchCharacterDetail(id: base.id)
            
            // Pick a "main" anime/manga title (english > romaji > native)
            var mainTitle: String?
            if let edges = detail.media?.edges, let first = edges.first {
                let t = first.node.title
                mainTitle = t.english ?? t.romaji ?? t.native
            }
            
            var data: [String: Any] = [
                "characterId": detail.id,
                "nameFull": detail.name.full
            ]
            
            if let img = detail.image?.large {
                data["imageLarge"] = img
            } else {
                data["imageLarge"] = base.imageURL.absoluteString   // fallback
            }
            
            if let gender = detail.gender, !gender.isEmpty {
                data["gender"] = gender
            }
            
            if let age = detail.age, !age.isEmpty {
                data["age"] = age
            }
            
            if let dob = detail.dateOfBirth {
                if let month = dob.month { data["birthMonth"] = month }
                if let day = dob.day { data["birthDay"] = day }
            }
            
            if let desc = detail.description, !desc.isEmpty {
                data["description"] = desc
            }
            
            if let mainTitle = mainTitle, !mainTitle.isEmpty {
                data["mainTitle"] = mainTitle
            }
            
            try await docRef.setData(data, merge: true)
        }
}

