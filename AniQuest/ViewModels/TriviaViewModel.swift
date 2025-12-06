import Foundation
import FirebaseFirestore

class TriviaViewModel: ObservableObject {
    @Published var questions: [TriviaQuestion] = []
    @Published var currentIndex: Int = 0
    @Published var score: Int = 0
    @Published var isFinished: Bool = false

    private let triviaService = FirebaseTriviaService()

    init() {
        loadTodayQuestions()
    }

    func loadTodayQuestions() {
        triviaService.fetchTodayTrivia { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let qs):
                    self.questions = qs
                case .failure:
                    self.questions = []
                }
            }
        }
    }

    func submitAnswer(_ answer: String) {
        guard currentIndex < questions.count else { return }

        if answer == questions[currentIndex].correctAnswer {
            score += 1
        }

        currentIndex += 1

        if currentIndex >= questions.count {
            isFinished = true
        }
    }
}
