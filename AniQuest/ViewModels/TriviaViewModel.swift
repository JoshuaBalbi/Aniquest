//
//  TriviaViewModel.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

import Foundation

class TriviaViewModel: ObservableObject {
    @Published var questions: [TriviaQuestion] = []
    @Published var currentIndex: Int = 0
    @Published var score: Int = 0
    @Published var isFinished: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""

    // Timer-related
    @Published var timeRemaining: Int = 20          // seconds per question
    @Published var timerActive: Bool = false

    private let triviaService = FirebaseTriviaService()
    private var timer: Timer?

    init() {
        loadTodayQuestions()
    }

    // MARK: - Load Questions

    func loadTodayQuestions() {
        isLoading = true
        errorMessage = ""
        isFinished = false
        currentIndex = 0
        score = 0
        stopTimer()

        triviaService.ensureTodayTrivia { result in
            DispatchQueue.main.async {
                self.isLoading = false

                switch result {
                case .success(let qs):
                    self.questions = qs
                    if !qs.isEmpty {
                        self.startTimerForCurrentQuestion()
                    }
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    self.questions = []
                }
            }
        }
    }

    // MARK: - Timer

    private func startTimerForCurrentQuestion() {
        stopTimer()
        timeRemaining = 20
        timerActive = true

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] t in
            guard let self = self else {
                t.invalidate()
                return
            }

            if self.timeRemaining > 0 {
                self.timeRemaining -= 1
            } else {
                // Time's up for this question
                self.timeUp()
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
        timerActive = false
    }

    private func timeUp() {
        // No points added, just move on
        nextQuestionOrFinish()
    }

    // MARK: - Answer Handling

    func submitAnswer(_ answer: String) {
        guard currentIndex < questions.count else { return }

        if answer == questions[currentIndex].correctAnswer {
            score += 1
        }

        nextQuestionOrFinish()
    }

    private func nextQuestionOrFinish() {
        stopTimer()

        currentIndex += 1

        if currentIndex >= questions.count {
            isFinished = true
        } else {
            startTimerForCurrentQuestion()
        }
    }

    deinit {
        stopTimer()
    }
}
