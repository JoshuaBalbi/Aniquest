//
//  ResultView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

//import SwiftUI
//
//struct ResultView: View {
//    @EnvironmentObject var authVM: AuthViewModel
//    let score: Int
//    
//    var body: some View {
//        VStack(spacing: 24) {
//            
//            Text("Results")
//                .font(.largeTitle.bold())
//            
//            Text("You scored \(score)/10")
//                .font(.title2)
//                .foregroundColor(.secondary)
//            
//            rewardHint
//            
//            // Reward button
//            if let userId = authVM.user?.id {
//                NavigationLink {
//                    RewardView(score: score, userId: userId)
//                } label: {
//                    Text("Go to Reward")
//                        .font(.headline)
//                        .foregroundColor(.white)
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.purple)
//                        .cornerRadius(16)
//                        .shadow(radius: 5)
//                }
//                .padding(.horizontal)
//                .padding(.top, 8)
//            } else {
//                Text("Log in to claim your reward.")
//                    .foregroundColor(.red)
//                    .padding(.horizontal)
//            }
//            
//            Spacer()
//        }
//        .padding()
//        .navigationTitle("Results")
//        .navigationBarTitleDisplayMode(.inline)
//    }
//    
//    @ViewBuilder
//    private var rewardHint: some View {
//        if score == 0 {
//            Text("No reward this time. Try again!")
//                .font(.subheadline)
//                .foregroundColor(.red)
//                .padding(.horizontal)
//        } else {
//            Text("Tap below to see your reward!")
//                .font(.subheadline)
//                .foregroundColor(.secondary)
//                .padding(.horizontal)
//        }
//    }
//}


import SwiftUI

struct ResultView: View {
    @EnvironmentObject var authVM: AuthViewModel
    let score: Int
    
    @State private var didSubmitScore = false
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Results")
                .font(.largeTitle.bold())
            
            Text("You scored \(score)/10")
                .font(.title2)
                .foregroundColor(.secondary)
            
            rewardHint
            
            if let userId = authVM.user?.id {
                NavigationLink {
                    RewardView(score: score, userId: userId)
                } label: {
                    Text("Go to Reward")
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
