//
//  ResultView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import SwiftUI

struct ResultView: View {
    @EnvironmentObject var authVM: AuthViewModel

    let score: Int

    @State private var hasSubmitted = false
    @State private var saveMessage: String = "Saving your score..."

    var body: some View {
        VStack(spacing: 20) {
            Text("Your Score: \(score)")
                .font(.largeTitle.bold())

            Text(saveMessage)
                .font(.subheadline)
                .foregroundColor(.secondary)

            NavigationLink("Back to Home") {
                HomeView()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .onAppear {
            submitIfNeeded()
        }
    }

    private func submitIfNeeded() {
        guard !hasSubmitted else { return }
        hasSubmitted = true

        authVM.submitScoreForToday(score) { error in
            DispatchQueue.main.async {
                if let error = error {
                    saveMessage = "Error saving score: \(error.localizedDescription)"
                } else {
                    saveMessage = "Score saved! ✅"
                }
            }
        }
    }
}
