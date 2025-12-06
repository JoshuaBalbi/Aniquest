//
//  TriviaAPIService.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


// Services/TriviaAPIService.swift
import Foundation

struct OpenTDBResponse: Decodable {
    let response_code: Int
    let results: [OpenTDBQuestion]
}

struct OpenTDBQuestion: Decodable {
    let question: String
    let correct_answer: String
    let incorrect_answers: [String]
}

class TriviaAPIService {
    static let shared = TriviaAPIService()

    private init() {}

    /// Fetches 10 trivia questions from the API and maps them to TriviaQuestion.
    func fetchDailyTrivia(completion: @escaping (Result<[TriviaQuestion], Error>) -> Void) {
        // Anime & Manga category (31) – tweak as needed
        let urlString = "https://opentdb.com/api.php?amount=10&category=31&type=multiple"

        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "BadURL", code: -1)))
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "NoData", code: -1)))
                return
            }

            do {
                let decoded = try JSONDecoder().decode(OpenTDBResponse.self, from: data)

                let today = Self.todayString()

                let questions: [TriviaQuestion] = decoded.results.map { q in
                    let questionText = Self.htmlDecoded(q.question)
                    let correctAnswer = Self.htmlDecoded(q.correct_answer)
                    let incorrects = q.incorrect_answers.map(Self.htmlDecoded)
                    var options = incorrects + [correctAnswer]
                    options.shuffle()

                    return TriviaQuestion(
                        id: UUID().uuidString,
                        question: questionText,              // optionally clean HTML later
                        correctAnswer: correctAnswer,
                        choices: options,
                        date: today
                    )
                }

                completion(.success(questions))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    static func todayString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
    
    private static func htmlDecoded(_ string: String) -> String {
        guard let data = string.data(using: .utf8) else { return string }

        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]

        if let attributed = try? NSAttributedString(data: data, options: options, documentAttributes: nil) {
            return attributed.string
        } else {
            return string
        }
    }
}

