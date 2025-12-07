//
//  CollectionViewModel.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

import Foundation
import FirebaseFirestore

@MainActor
class CollectionViewModel: ObservableObject {
    @Published var characters: [SavedCharacter] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let db = Firestore.firestore()
    private var listener: ListenerRegistration?
    
    init(userId: String) {
        listen(for: userId)
    }
    
    deinit {
        listener?.remove()
    }
    
    private func listen(for userId: String) {
        isLoading = true
        errorMessage = nil
        
        listener = db.collection("users")
            .document(userId)
            .collection("collections")           // make sure this matches Firestore
            .order(by: "acquiredAt", descending: true)
            .addSnapshotListener { [weak self] snapshot, error in
                guard let self = self else { return }
                
                if let error = error {
                    self.isLoading = false
                    self.errorMessage = error.localizedDescription
                    self.characters = []
                    return
                }
                
                let docs = snapshot?.documents ?? []
                let baseCharacters = docs.compactMap { SavedCharacter(doc: $0) }
                
                self.isLoading = false
                self.errorMessage = nil
                self.characters = baseCharacters   // show basic data immediately
                
                // Enrich with main anime title from /characters
                Task {
                    await self.loadAnimeTitles(for: baseCharacters)
                }
            }
    }
    
    /// Load main anime/manga title from /characters/{id}.mainTitle
    private func loadAnimeTitles(for baseCharacters: [SavedCharacter]) async {
        let uniqueIds = Set(baseCharacters.map { $0.characterId })
        var titlesById: [Int: [String]] = [:]
        
        for id in uniqueIds {
            do {
                let snapshot = try await db
                    .collection("characters")
                    .document(String(id))
                    .getDocument()
                
                guard let data = snapshot.data(),
                      let mainTitle = data["mainTitle"] as? String,
                      !mainTitle.isEmpty else {
                    continue
                }
                
                titlesById[id] = [mainTitle]
            } catch {
                print("Error loading character doc \(id): \(error)")
            }
        }
        
        await MainActor.run {
            self.characters = baseCharacters.map { char in
                var mutable = char
                mutable.animeTitles = titlesById[char.characterId] ?? []
                return mutable
            }
        }
    }
}


//import Foundation
//import FirebaseFirestore
//
//@MainActor
//class CollectionViewModel: ObservableObject {
//    @Published var characters: [SavedCharacter] = []
//    @Published var isLoading = false
//    @Published var errorMessage: String?
//    
//    private let db = Firestore.firestore()
//    private var listener: ListenerRegistration?
//    
//    init(userId: String) {
//        listen(for: userId)
//    }
//    
//    deinit {
//        listener?.remove()
//    }
//    
//    private func listen(for userId: String) {
//        isLoading = true
//        errorMessage = nil
//        
//        listener = db.collection("users")
//            .document(userId)
//            .collection("collections")           // make sure this matches your subcollection name
//            .order(by: "acquiredAt", descending: true)
//            .addSnapshotListener { [weak self] snapshot, error in
//                guard let self = self else { return }
//                
//                if let error = error {
//                    self.isLoading = false
//                    self.errorMessage = error.localizedDescription
//                    self.characters = []
//                    return
//                }
//                
//                let docs = snapshot?.documents ?? []
//                let baseCharacters = docs.compactMap { SavedCharacter(doc: $0) }
//                
//                self.isLoading = false
//                self.errorMessage = nil
//                self.characters = baseCharacters   // show basic data immediately
//                
//                // Enrich with anime/manga titles from /characters
//                Task {
//                    await self.loadAnimeTitles(for: baseCharacters)
//                }
//            }
//    }
//    
//    /// Load anime/manga titles from /characters/{id}.media and merge into SavedCharacter.animeTitles
//    private func loadAnimeTitles(for baseCharacters: [SavedCharacter]) async {
//        let uniqueIds = Set(baseCharacters.map { $0.characterId })
//        var titlesById: [Int: [String]] = [:]
//        
//        for id in uniqueIds {
//            do {
//                let snapshot = try await db
//                    .collection("characters")
//                    .document(String(id))
//                    .getDocument()
//                
//                guard let data = snapshot.data(),
//                      let mediaArray = data["media"] as? [[String: Any]] else {
//                    continue
//                }
//                
//                var titles: [String] = []
//                for item in mediaArray {
//                    if let t = item["titleEnglish"] as? String, !t.isEmpty {
//                        titles.append(t)
//                    }
//                    if let t = item["titleRomaji"] as? String, !t.isEmpty {
//                        titles.append(t)
//                    }
//                    if let t = item["titleNative"] as? String, !t.isEmpty {
//                        titles.append(t)
//                    }
//                }
//                
//                if !titles.isEmpty {
//                    titlesById[id] = Array(Set(titles)) // unique
//                }
//            } catch {
//                print("Error loading character doc \(id): \(error)")
//            }
//        }
//        
//        await MainActor.run {
//            self.characters = baseCharacters.map { char in
//                var mutable = char
//                mutable.animeTitles = titlesById[char.characterId] ?? []
//                return mutable
//            }
//        }
//    }
//}
