//
//  AnswerReviewView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/7/25.
//


//
//  AnswerReviewView.swift
//  AniQuest
//

import SwiftUI

struct AnswerReviewView: View {
    @StateObject private var vm = AnswerReviewViewModel()
    
    var body: some View {
        Group {
            if vm.isLoading {
                VStack {
                    Spacer()
                    ProgressView("Loading answers…")
                    Spacer()
                }
            } else if let error = vm.errorMessage {
                VStack(spacing: 12) {
                    Spacer()
                    Text("Couldn't load today's answers.")
                        .font(.headline)
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                    Spacer()
                }
                .padding()
            } else if vm.questions.isEmpty {
                VStack(spacing: 8) {
                    Spacer()
                    Text("No trivia answers found for today.")
                        .font(.headline)
                    Text("Check back when a new daily quiz is available.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                    Spacer()
                }
                .padding()
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Correct Answers")
                            .font(.largeTitle.bold())
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.bottom, 8)
                        
                        ForEach(Array(vm.questions.enumerated()), id: \.1.id) { index, item in
                            VStack(alignment: .leading, spacing: 8) {
                                // Question number
                                Text("Question \(index + 1)")
                                    .font(.headline)
                                
                                // Question text
                                Text(item.question)
                                    .font(.subheadline)
                                    .foregroundColor(.primary)
                                
                                // Correct answer
                                HStack(alignment: .firstTextBaseline, spacing: 4) {
                                    Text("Correct Answer:")
                                        .font(.subheadline.bold())
                                    Text(item.correctAnswer)
                                        .font(.subheadline)
                                        .foregroundColor(.green)
                                }
                            }
                            .padding()
                            .background(Color(.systemBackground))
                            .cornerRadius(16)
                            .shadow(color: Color.black.opacity(0.08),
                                    radius: 4, x: 0, y: 2)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Answers")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            vm.loadTodayQuestions()
        }
    }
}
