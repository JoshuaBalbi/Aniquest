//
//  CharacterDetailViewModel.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation
import FirebaseFirestore

@MainActor
class CharacterDetailViewModel: ObservableObject {
    @Published var record: CharacterRecord?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let db = Firestore.firestore()
    
    init(characterId: Int) {
        Task {
            await fetch(characterId: characterId)
        }
    }
    
    func fetch(characterId: Int) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let snapshot = try await db
                .collection("characters")
                .document(String(characterId))
                .getDocument()
            
            guard let record = CharacterRecord(snapshot: snapshot) else {
                errorMessage = "No extra info available for this character yet."
                isLoading = false
                return
            }
            
            self.record = record
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
