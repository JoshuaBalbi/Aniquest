import Foundation

class TriviaAPIService {
    static let shared = TriviaAPIService()

    func fetchDailyTrivia(completion: @escaping (Result<[TriviaQuestion], Error>) -> Void) {
        // Placeholder API — we replace later
        let urlString = "https://opentdb.com/api.php?amount=10&type=multiple"

        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }

            // We will decode this properly later
            // For now return an empty array so app compiles
            completion(.success([]))

        }.resume()
    }
}
