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
    
    @State private var didSubmitScore = false
    @State private var hasClaimedRewardToday = false   // set from RewardView
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Results")
                .font(.largeTitle.bold())
            
            Text("You scored \(score)/10")
                .font(.title2)
                .foregroundColor(.secondary)
            
            // 🔹 Only show the original hint if reward NOT claimed
            if !hasClaimedRewardToday {
                rewardHint
            } else {
                Text("Reward for today already claimed.")
                    .font(.subheadline)
                    .foregroundColor(.green)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            Spacer().frame(height: 200)
            if let userId = authVM.user?.id {
                if hasClaimedRewardToday {
                    // 🔹 After reward claimed: two buttons
                    VStack(spacing: 12) {
                        NavigationLink {
                            CollectionView(userId: userId)   // replace with your real collection view
                        } label: {
                            Text("View Collection")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.purple)
                                .cornerRadius(16)
                                .shadow(radius: 5)
                        }
                        
                        NavigationLink {
                            AnswerReviewView()              
                        } label: {
                            Text("View Correct Answers")
                                .font(.headline)
                                .foregroundColor(.purple)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.purple, lineWidth: 2)
                                )
                                .shadow(radius: 3)
                        }
                    }
                    .padding(.horizontal)
                } else {
                    // 🔹 Before reward claimed: go to Reward screen
                    NavigationLink {
                        RewardView(
                            score: score,
                            userId: userId,
                            hasClaimedRewardToday: $hasClaimedRewardToday
                        )
                    } label: {
                        Text("View Reward")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.purple)
                            .cornerRadius(16)
                            .shadow(radius: 5)
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                }
            } else {
                Text("Log in to claim your reward.")
                    .foregroundColor(.red)
                    .padding(.horizontal)
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Results")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            submitScoreIfNeeded()
        }
    }
    
    private func submitScoreIfNeeded() {
        guard !didSubmitScore else { return }
        didSubmitScore = true
        
        Task {
            await authVM.submitScoreForToday(score)
            print("Score submitted for today.")
        }
    }
    
    @ViewBuilder
    private var rewardHint: some View {
        if score == 0 {
            Text("No reward this time. Try again for a chance to earn a character!")
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundColor(.red)
                .padding(.horizontal)
        } else {
            Text("Tap below to see what character you earn based on your score!")
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)
        }
    }
}
