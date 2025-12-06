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

                    VStack(spacing: 24) {
                        // Timer display
                        Text("Time remaining: \(vm.timeRemaining)s")
                            .font(.headline)
                            .foregroundColor(vm.timeRemaining <= 5 ? .red : .primary)

                        // Big question box
                        VStack(alignment: .center, spacing: 12) {
                            Text("Question \(vm.currentIndex + 1) of \(vm.questions.count)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)

                            Text(q.question)
                                .font(.title3.bold())
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, minHeight: 140, alignment: .center)
                        .background(Color(UIColor.secondarySystemBackground))
                        .cornerRadius(20)

                        // Answer buttons – whole pill tappable
                        ForEach(q.choices, id: \.self) { choice in
                            AnswerButton(title: choice) {
                                vm.submitAnswer(choice)
                            }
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

// Reusable full-width answer button where the whole row is tappable
struct AnswerButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.body)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color(red: 0.85, green: 0.92, blue: 1.0)) // light blue
                .cornerRadius(12)
        }
        .buttonStyle(.plain)           // remove default blue button style
        .contentShape(Rectangle())     // make entire rounded rect tappable
    }
}
