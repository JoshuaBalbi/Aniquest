//
//  FirebaseUserService.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import Foundation
import FirebaseAuth
import FirebaseFirestore

class FirebaseUserService {
    private let auth = Auth.auth()
    private let db = Firestore.firestore()

    func signUp(email: String, password: String, username: String,
                completion: @escaping (Result<Void, Error>) -> Void) {

        auth.createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let uid = result?.user.uid else {
                completion(.failure(NSError(domain: "", code: -1)))
                return
            }

            let profile: [String: Any] = [
                "email": email,
                "username": username,
                "totalScore": 0
            ]

            self.db.collection("users").document(uid).setData(profile) { error in
                if let error = error {
                    completion(.failure(error))
                } else {
                    completion(.success(()))
                }
            }
        }
    }

    func login(email: String, password: String,
               completion: @escaping (Result<Void, Error>) -> Void) {
        auth.signIn(withEmail: email, password: password) { _, error in
            if let error = error {
                completion(.failure(error))
            } else {
                completion(.success(()))
            }
        }
    }
}
