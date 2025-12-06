//
//  AuthViewModel.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation
import FirebaseAuth
import FirebaseFirestore

class AuthViewModel: ObservableObject {
    @Published var user: UserProfile?
    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String = ""

    private let auth = Auth.auth()
    private let db = Firestore.firestore()

    init() {
        listenToAuthState()
    }

    // MARK: - Auth Listener
    func listenToAuthState() {
        auth.addStateDidChangeListener { _, firebaseUser in
            if let firebaseUser = firebaseUser {
                self.fetchUserProfile(uid: firebaseUser.uid)
            } else {
                self.user = nil
                self.isLoggedIn = false
            }
        }
    }

    func signUp(email: String, password: String, username: String) {
        errorMessage = ""

        auth.createUser(withEmail: email, password: password) { result, error in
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
                "scores": [],   // only scores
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

        auth.signIn(withEmail: email, password: password) { result, error in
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

            // Explicitly load profile and mark logged in
            self.fetchUserProfile(uid: uid)
        }
    }


    // MARK: - Logout
    func logout() {
        try? auth.signOut()
        self.user = nil
        self.isLoggedIn = false
    }
    
    func refreshUserProfile() {
        guard let uid = auth.currentUser?.uid else { return }
        fetchUserProfile(uid: uid)
    }


    private func fetchUserProfile(uid: String) {
        db.collection("users").document(uid).getDocument { snapshot, error in
            DispatchQueue.main.async {
                if let error = error {
                    self.errorMessage = "Failed to load profile: \(error.localizedDescription)"
                    self.isLoggedIn = true
                    return
                }

                guard let data = snapshot?.data(),
                      let email = data["email"] as? String,
                      let username = data["username"] as? String
                else {
                    self.errorMessage = "No profile found for this user."
                    self.isLoggedIn = true
                    return
                }

                let rawScores = data["scores"] as? [[String: Any]] ?? []

                let scores: [ScoreEntry] = rawScores.compactMap { dict in
                    guard let date = dict["date"] as? String,
                          let score = dict["score"] as? Int else { return nil }
                    return ScoreEntry(date: date, score: score)
                }

                self.user = UserProfile(
                    id: uid,
                    email: email,
                    username: username,
                    scores: scores,
                    collections:[]
                )

                self.isLoggedIn = true
            }
        }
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



    /// Records today's score for the current user and increments totalScore.
    func submitScoreForToday(_ score: Int, completion: @escaping (Error?) -> Void) {
        guard let uid = auth.currentUser?.uid else {
            completion(NSError(domain: "NoUser", code: -1))
            return
        }

        let today = FirebaseTriviaService.todayString()
        let userRef = db.collection("users").document(uid)

        let scoreEntry: [String: Any] = [
            "date": today,
            "score": score
        ]

        userRef.updateData([
            "scores": FieldValue.arrayUnion([scoreEntry])
        ]) { error in
            if error == nil {
                DispatchQueue.main.async {
                    if let currentUser = self.user {
                        var newScores = currentUser.scores
                        newScores.append(ScoreEntry(date: today, score: score))

                        self.user = UserProfile(
                            id: currentUser.id,
                            email: currentUser.email,
                            username: currentUser.username,
                            scores: newScores,
                            collections:[]
                        )
                    }
                }
            }
            completion(error)
        }
    }


}
