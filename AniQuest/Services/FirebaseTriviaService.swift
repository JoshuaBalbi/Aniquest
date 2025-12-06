import Foundation
import FirebaseFirestore

class FirebaseTriviaService {
    private let db = Firestore.firestore()

    func fetchTodayTrivia(completion: @escaping (Result<[TriviaQuestion], Error>) -> Void) {
        let today = Self.todayString()

        db.collection("dailyTrivia")
            .document(today)
            .collection("questions")
            .getDocuments { snapshot, error in

                if let error = error {
                    completion(.failure(error))
                    return
                }

                let docs = snapshot?.documents ?? []
                let questions = docs.compactMap { try? $0.data(as: TriviaQuestion.self) }
                completion(.success(questions))
            }
    }

    func storeTriviaForToday(_ questions: [TriviaQuestion]) {
        let today = Self.todayString()

        let batch = db.batch()
        let collection = db.collection("dailyTrivia").document(today).collection("questions")

        for q in questions {
            let ref = collection.document(q.id)
            batch.setData([
                "id": q.id,
                "question": q.question,
                "correctAnswer": q.correctAnswer,
                "choices": q.choices,
                "date": q.date
            ], forDocument: ref)
        }

        batch.commit { error in
            if let error = error {
                print("Error storing trivia: \(error)")
            }
        }
    }

    static func todayString() -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: Date())
    }
}
