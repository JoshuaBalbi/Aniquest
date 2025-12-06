//
//  TriviaView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

import SwiftUI

struct TriviaView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @StateObject var vm = TriviaViewModel()

    @State private var checkedStatus = false
    @State private var hasPlayedToday = false
    @State private var previousScore: Int?

    var body: some View {
        VStack {
            if !checkedStatus {
                ProgressView("Checking today's game...")
            } else if hasPlayedToday {
                VStack(spacing: 20) {
                    Text("You already played today's quiz! ✅")
                        .font(.title3.bold())
                        .multilineTextAlignment(.center)

                    if let previousScore = previousScore {
                        Text("Today's score: \(previousScore)")
                            .font(.headline)
                    }

                    Text("Come back tomorrow for a new set of questions.")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)
                }
                .padding()
            } else {
                // Not played today → show quiz
                if vm.isLoading {
                    ProgressView("Loading questions...")
                } else if !vm.errorMessage.isEmpty {
                    Text("Error: \(vm.errorMessage)")
                        .foregroundColor(.red)
                } else if vm.isFinished {
                    ResultView(score: vm.score)
                } else if vm.questions.isEmpty {
                    Text("No questions available for today.")
                } else {
                    let q = vm.questions[vm.currentIndex]

                    VStack(spacing: 20) {
                        // Timer display
                        Text("Time remaining: \(vm.timeRemaining)s")
                            .font(.headline)
                            .foregroundColor(vm.timeRemaining <= 5 ? .red : .primary)

                        Text(q.question)
                            .font(.title3)
                            .multilineTextAlignment(.center)
                            .padding()

                        ForEach(q.choices, id: \.self) { choice in
                            Button(choice) {
                                vm.submitAnswer(choice)
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue.opacity(0.2))
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                }
            }
        }
        .padding()
        .onAppear {
            if !checkedStatus {
                authVM.hasPlayedToday { hasPlayed, score in
                    DispatchQueue.main.async {
                        self.hasPlayedToday = hasPlayed
                        self.previousScore = score
                        self.checkedStatus = true
                    }
                }
            }
        }
    }
}
