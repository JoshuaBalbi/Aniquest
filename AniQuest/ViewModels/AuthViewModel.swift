//
//  AuthViewModel.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


//import Foundation
//import FirebaseAuth
//import FirebaseFirestore
//
//class AuthViewModel: ObservableObject {
//    @Published var user: UserProfile?
//    @Published var isLoggedIn: Bool = false
//    @Published var errorMessage: String = ""
//
//    private let auth = Auth.auth()
//    private let db = Firestore.firestore()
//
//    init() {
//        listenToAuthState()
//    }
//
//    // MARK: - Auth Listener
//    func listenToAuthState() {
//        auth.addStateDidChangeListener { _, firebaseUser in
//            if let firebaseUser = firebaseUser {
//                self.fetchUserProfile(uid: firebaseUser.uid)
//            } else {
//                self.user = nil
//                self.isLoggedIn = false
//            }
//        }
//    }
//
//    func signUp(email: String, password: String, username: String) {
//        errorMessage = ""
//
//        auth.createUser(withEmail: email, password: password) { result, error in
//            if let error = error {
//                DispatchQueue.main.async {
//                    self.errorMessage = error.localizedDescription
//                }
//                return
//            }
//
//            guard let uid = result?.user.uid else { return }
//
//            let profile: [String: Any] = [
//                "email": email,
//                "username": username,
//                "scores": [],   // only scores
//                "collections": []
//            ]
//
//            self.db.collection("users").document(uid).setData(profile) { error in
//                if let error = error {
//                    DispatchQueue.main.async {
//                        self.errorMessage = error.localizedDescription
//                    }
//                } else {
//                    self.fetchUserProfile(uid: uid)
//                }
//            }
//        }
//    }
//
////    /// Sets the current user's profile picture based on a SavedCharacter
////    /// Set the current user's profile picture based on a SavedCharacter
////    func setProfileCharacter(from saved: SavedCharacter) async throws {
////        guard let currentUser = Auth.auth().currentUser else {
////            throw NSError(
////                domain: "AuthError",
////                code: 0,
////                userInfo: [NSLocalizedDescriptionKey: "Not logged in"]
////            )
////        }
////        
////        let db = Firestore.firestore()
////        let data: [String: Any] = [
////            "profileCharacterId": saved.characterId,
////            "profileCharacterName": saved.name,
////            "profileImageUrl": saved.imageUrl
////        ]
////        
////        // 1) Update Firestore
////        try await db.collection("users")
////            .document(currentUser.uid)
////            .updateData(data)
////        
////        // 2) Update in-memory profile so HomeView refreshes immediately
////        if let profile = self.user {
////            self.user = UserProfile(
////                id: profile.id,
////                email: profile.email,
////                username: profile.username,
////                scores: profile.scores,
////                collections: profile.collections,
////                profileCharacterId: saved.characterId,
////                profileCharacterName: saved.name,
////                profileImageUrl: saved.imageUrl
////            )
////        }
////    }
//    
//    
//    // MARK: - Login
//    func login(email: String, password: String) {
//        errorMessage = ""
//
//        guard !email.isEmpty, !password.isEmpty else {
//            self.errorMessage = "Please enter both email and password."
//            return
//        }
//
//        auth.signIn(withEmail: email, password: password) { result, error in
//            if let error = error {
//                DispatchQueue.main.async {
//                    self.errorMessage = error.localizedDescription
//                }
//                return
//            }
//
//            guard let uid = result?.user.uid else {
//                DispatchQueue.main.async {
//                    self.errorMessage = "Login failed: missing user ID."
//                }
//                return
//            }
//
//            // Explicitly load profile and mark logged in
//            self.fetchUserProfile(uid: uid)
//        }
//    }
//    
//    func reloadCurrentUser() async throws {
//        guard let current = Auth.auth().currentUser else { return }
//        
//        let doc = try await db.collection("users")
//            .document(current.uid)
//            .getDocument()
//        
//        guard let data = doc.data() else { return }
//        
//        self.user = UserProfile(id: doc.documentID, data: data)
//    }
//
//
//    // MARK: - Logout
//    func logout() {
//        try? auth.signOut()
//        self.user = nil
//        self.isLoggedIn = false
//    }
//    
//    func refreshUserProfile() {
//        guard let uid = auth.currentUser?.uid else { return }
//        fetchUserProfile(uid: uid)
//    }
//
//
//    private func fetchUserProfile(uid: String) {
//        db.collection("users").document(uid).getDocument { snapshot, error in
//            DispatchQueue.main.async {
//                if let error = error {
//                    self.errorMessage = "Failed to load profile: \(error.localizedDescription)"
//                    self.isLoggedIn = true
//                    return
//                }
//
//                guard let data = snapshot?.data(),
//                      let email = data["email"] as? String,
//                      let username = data["username"] as? String
//                else {
//                    self.errorMessage = "No profile found for this user."
//                    self.isLoggedIn = true
//                    return
//                }
//
//                let rawScores = data["scores"] as? [[String: Any]] ?? []
//
//                let scores: [ScoreEntry] = rawScores.compactMap { dict in
//                    guard let date = dict["date"] as? String,
//                          let score = dict["score"] as? Int else { return nil }
//                    return ScoreEntry(date: date, score: score)
//                }
//
//                self.user = UserProfile(
//                    id: uid,
//                    email: email,
//                    username: username,
//                    scores: scores,
//                    collections:[]
//                )
//
//                self.isLoggedIn = true
//            }
//        }
//    }
//
//
//
//    // MARK: - DAILY GAME HELPERS
//
//    func hasPlayedToday(completion: @escaping (Bool, Int?) -> Void) {
//        guard let user = user else {
//            completion(false, nil)
//            return
//        }
//
//        let today = FirebaseTriviaService.todayString()
//
//        if let entry = user.scores.first(where: { $0.date == today }) {
//            completion(true, entry.score)
//        } else {
//            completion(false, nil)
//        }
//    }
//
//    @MainActor
//    func submitScoreForToday(_ score: Int) async {
//        guard var currentUser = user else { return }
//        
//        // 1. Build today's date
//        let formatter = DateFormatter()
//        formatter.dateFormat = "yyyy-MM-dd"
//        let today = formatter.string(from: Date())
//        
//        // 2. Update scores array
//        var updatedScores = currentUser.scores
//        
//        if let idx = updatedScores.firstIndex(where: { $0.date == today }) {
//            updatedScores[idx] = ScoreEntry(date: today, score: score)
//        } else {
//            updatedScores.append(ScoreEntry(date: today, score: score)
//            )
//        }
//        
//        // 3. Update local user
//        currentUser = UserProfile(
//            id: currentUser.id,
//            email: currentUser.email,
//            username: currentUser.username,
//            scores: updatedScores,
//            collections: currentUser.collections
//        )
//        self.user = currentUser
//        
//        // 4. Push to Firestore (users/{id}.scores as array of maps)
//        let scoresData: [[String: Any]] = updatedScores.map { entry in
//            [
//                "date": entry.date,
//                "score": entry.score
//            ]
//        }
//        
//        do {
//            try await db.collection("users")
//                .document(currentUser.id)
//                .updateData(["scores": scoresData])
//        } catch {
//            print("Failed to update scores in Firestore: \(error)")
//        }
//    }
//}
//
//@MainActor
//extension AuthViewModel {
//    func setProfileCharacter(from saved: SavedCharacter) async throws {
//        guard let currentUser = Auth.auth().currentUser else {
//            throw NSError(
//                domain: "AuthError",
//                code: 0,
//                userInfo: [NSLocalizedDescriptionKey: "Not logged in"]
//            )
//        }
//        
//        let data: [String: Any] = [
//            "profileCharacterId": saved.characterId,
//            "profileCharacterName": saved.name,
//            "profileImageUrl": saved.imageUrl
//        ]
//        
//        // 1) Update Firestore
//        try await db.collection("users")
//            .document(currentUser.uid)
//            .updateData(data)
//        
//        // 2) Reload the user from Firestore so `authVM.user` is in sync
//        try await reloadCurrentUser()
//    }
//}









import Foundation
import FirebaseAuth
import FirebaseFirestore

class AuthViewModel: ObservableObject {
    @Published var user: UserProfile?
    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String = ""
    
    private let auth = Auth.auth()
    let db = Firestore.firestore()
    
    init() {
        listenToAuthState()
    }
    
    // MARK: - Auth Listener
    func listenToAuthState() {
        auth.addStateDidChangeListener { [weak self] _, firebaseUser in
            guard let self = self else { return }
            
            if let firebaseUser = firebaseUser {
                self.fetchUserProfile(uid: firebaseUser.uid)
            } else {
                DispatchQueue.main.async {
                    self.user = nil
                    self.isLoggedIn = false
                }
            }
        }
    }
    
    // MARK: - Sign Up
    func signUp(email: String, password: String, username: String) {
        errorMessage = ""
        
        auth.createUser(withEmail: email, password: password) { [weak self] result, error in
            guard let self = self else { return }
            
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                }
                return
            }
            
            guard let uid = result?.user.uid else { return }
            
            let profile: [String: Any] = [
                "email": email,
                "username": username,
                "scores": [],
                "collections": []
            ]
            
            self.db.collection("users").document(uid).setData(profile) { error in
                if let error = error {
                    DispatchQueue.main.async {
                        self.errorMessage = error.localizedDescription
                    }
                } else {
                    self.fetchUserProfile(uid: uid)
                }
            }
        }
    }
    
    // MARK: - Login
    func login(email: String, password: String) {
        errorMessage = ""
        
        guard !email.isEmpty, !password.isEmpty else {
            self.errorMessage = "Please enter both email and password."
            return
        }
        
        auth.signIn(withEmail: email, password: password) { [weak self] result, error in
            guard let self = self else { return }
            
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                }
                return
            }
            
            guard let uid = result?.user.uid else {
                DispatchQueue.main.async {
                    self.errorMessage = "Login failed: missing user ID."
                }
                return
            }
            
            self.fetchUserProfile(uid: uid)
        }
    }
    
    // MARK: - Reload from Firestore (used after profile picture change)
    func reloadCurrentUser() async throws {
        guard let current = Auth.auth().currentUser else { return }
        
        let doc = try await db.collection("users")
            .document(current.uid)
            .getDocument()
        
        guard let data = doc.data() else { return }
        
        await MainActor.run {
            self.user = UserProfile(id: doc.documentID, data: data)
            self.isLoggedIn = true
        }
    }
    
    // MARK: - Logout
    func logout() {
        try? auth.signOut()
        self.user = nil
        self.isLoggedIn = false
    }
    
    // MARK: - Fetch profile once (used by listener/login)
    private func fetchUserProfile(uid: String) {
        db.collection("users").document(uid).getDocument { [weak self] snapshot, error in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                if let error = error {
                    self.errorMessage = "Failed to load profile: \(error.localizedDescription)"
                    self.isLoggedIn = true
                    return
                }
                
                guard let snapshot = snapshot,
                      let data = snapshot.data() else {
                    self.errorMessage = "No profile found for this user."
                    self.isLoggedIn = true
                    return
                }
                
                self.user = UserProfile(id: snapshot.documentID, data: data)
                self.isLoggedIn = true
            }
        }
    }
    
    func refreshUserProfile() {
        guard let uid = auth.currentUser?.uid else { return }
        fetchUserProfile(uid: uid)
    }
    
    // MARK: - DAILY GAME HELPERS
    
    func hasPlayedToday(completion: @escaping (Bool, Int?) -> Void) {
        guard let user = user else {
            completion(false, nil)
            return
        }
        
        let today = FirebaseTriviaService.todayString()
        
        if let entry = user.scores.first(where: { $0.date == today }) {
            completion(true, entry.score)
        } else {
            completion(false, nil)
        }
    }
    
    @MainActor
    func submitScoreForToday(_ score: Int) async {
        guard var currentUser = user else { return }
        
        // 1. Build today's date
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let today = formatter.string(from: Date())
        
        // 2. Update scores array
        var updatedScores = currentUser.scores
        
        if let idx = updatedScores.firstIndex(where: { $0.date == today }) {
            updatedScores[idx] = ScoreEntry(date: today, score: score)
        } else {
            updatedScores.append(ScoreEntry(date: today, score: score))
        }
        
        // 3. Update local user (preserve profile fields)
        currentUser = UserProfile(
            id: currentUser.id,
            email: currentUser.email,
            username: currentUser.username,
            scores: updatedScores,
            collections: currentUser.collections,
            profileCharacterId: currentUser.profileCharacterId,
            profileCharacterName: currentUser.profileCharacterName,
            profileImageUrl: currentUser.profileImageUrl,
            profileRarity:  currentUser.profileRarity
        )
        self.user = currentUser
        
        // 4. Push to Firestore
        let scoresData: [[String: Any]] = updatedScores.map { entry in
            [
                "date": entry.date,
                "score": entry.score
            ]
        }
        
        do {
            try await db.collection("users")
                .document(currentUser.id)
                .updateData(["scores": scoresData])
        } catch {
            print("Failed to update scores in Firestore: \(error)")
        }
    }
}

// MARK: - Profile picture helper

@MainActor
extension AuthViewModel {
    func setProfileCharacter(from saved: SavedCharacter) async throws {
        guard let currentUser = Auth.auth().currentUser else {
            throw NSError(
                domain: "AuthError",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Not logged in"]
            )
        }
        
        let data: [String: Any] = [
            "profileCharacterId": saved.characterId,
            "profileCharacterName": saved.name,
            "profileImageUrl": saved.imageUrl,
            "profileRarity": saved.rarity.rawValue
        ]
        
        // 1) Update Firestore
        try await db.collection("users")
            .document(currentUser.uid)
            .updateData(data)
        
        // 2) Reload the user so `user.profileImageUrl` is always in sync
        try await reloadCurrentUser()
    }
}





