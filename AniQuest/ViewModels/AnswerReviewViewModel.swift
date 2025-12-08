//
//  AnswerReviewViewModel.swift
//  AniQuest
//

import Foundation

class AnswerReviewViewModel: ObservableObject {
    @Published var questions: [TriviaQuestion] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let triviaService = FirebaseTriviaService()

    func loadTodayQuestions() {
        isLoading = true
        errorMessage = nil

        triviaService.ensureTodayTrivia { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoading = false

                switch result {
                case .success(let questions):
                    self.questions = questions
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
