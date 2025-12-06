import Foundation

struct TriviaQuestion: Identifiable, Codable {
    var id: String = UUID().uuidString
    let question: String
    let correctAnswer: String
    let choices: [String]
    let date: String // yyyy-MM-dd
}
