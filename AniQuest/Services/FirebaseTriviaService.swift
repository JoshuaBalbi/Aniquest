//
//  FirebaseTriviaService.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//
import Foundation
import FirebaseFirestore

class FirebaseTriviaService {
    private let db = Firestore.firestore()

    // PUBLIC: Make sure today's questions exist, then return them.
    func ensureTodayTrivia(completion: @escaping (Result<[TriviaQuestion], Error>) -> Void) {
        let today = Self.todayString()

        // 1) Check Firestore first
        let collection = db.collection("dailyTrivia")
            .document(today)
            .collection("questions")

        collection.getDocuments { snapshot, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            let docs = snapshot?.documents ?? []

            if !docs.isEmpty {
                // Already have today's questions — map & return.
                let questions = docs.compactMap { doc -> TriviaQuestion? in
                    let data = doc.data()

                    guard
                        let question = data["question"] as? String,
                        let correctAnswer = data["correctAnswer"] as? String,
                        let choices = data["choices"] as? [String],
                        let date = data["date"] as? String
                    else {
                        return nil
                    }

                    let id = data["id"] as? String ?? doc.documentID

                    return TriviaQuestion(
                        id: id,
                        question: question,
                        correctAnswer: correctAnswer,
                        choices: choices,
                        date: date
                    )
                }

                completion(.success(questions))
                return
            }

            // 2) No questions yet → Fetch from API & store.
            TriviaAPIService.shared.fetchDailyTrivia { apiResult in
                switch apiResult {
                case .failure(let error):
                    completion(.failure(error))

                case .success(let questions):
                    self.storeTriviaForToday(questions) { storeError in
                        if let storeError = storeError {
                            completion(.failure(storeError))
                        } else {
                            completion(.success(questions))
                        }
                    }
                }
            }
        }
    }

    // PRIVATE: Save a batch of questions as today's set
    private func storeTriviaForToday(_ questions: [TriviaQuestion],
                                     completion: @escaping (Error?) -> Void) {
        let today = Self.todayString()

        let batch = db.batch()
        let collection = db.collection("dailyTrivia")
            .document(today)
            .collection("questions")

        for q in questions {
            let docRef = collection.document(q.id)
            let data: [String: Any] = [
                "id": q.id,
                "question": q.question,
                "correctAnswer": q.correctAnswer,
                "choices": q.choices,
                "date": q.date
            ]
            batch.setData(data, forDocument: docRef)
        }

        batch.commit { error in
            completion(error)
        }
    }

    static func todayString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
}
