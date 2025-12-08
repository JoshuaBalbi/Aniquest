//
//  RewardView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

import SwiftUI

struct RewardView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = RewardViewModel()
    
    let score: Int
    let userId: String
    
    @Binding var hasClaimedRewardToday: Bool
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Your Reward")
                .font(.largeTitle.bold())

            Text("Score: \(score)/10")
                .font(.headline)
                .foregroundColor(.secondary)
            
            // Main content
            if let character = vm.rewardedCharacter {
                VStack {
                    AsyncImage(url: character.imageURL) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                        case .success(let img):
                            img
                                .resizable()
                                .scaledToFit()
                                .frame(width: 200, height: 280)
                        case .failure:
                            Color.gray.frame(width: 200, height: 280)
                        @unknown default:
                            EmptyView()
                        }
                    }
                    
                    Text(character.name)
                        .font(.title2.bold())
                    
                    Text(character.rarityLabel)
                        .font(.headline)
                        .padding(8)
                        .background(character.rarityColor.opacity(0.2))
                        .cornerRadius(12)
                }
            } else if vm.isLoading {
                ProgressView("Loading reward…")
            } else if let err = vm.errorMessage {
                Text(err)
                    .foregroundColor(.red)
            } else {
                Text("Tap the button to claim your reward!")
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Bottom buttons
            if vm.hasClaimedReward, vm.rewardedCharacter != nil {
                // ✅ After reward claimed
                Button {
                    // Return to Results screen
                    dismiss()
                } label: {
                    Text("Return to Results")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.purple)
                        .cornerRadius(16)
                }
                .padding(.horizontal)
                
                // 👉 If you have a collection screen, you can add:
                /*
                NavigationLink {
                    CollectionView(userId: userId) // update to your actual view
                } label: {
                    Text("View Collection")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.purple, lineWidth: 2)
                        )
                }
                .padding(.horizontal)
                */
                
            } else {
                // Before claiming
                Button {
                    Task {
                        await vm.claimReward(score: score, userId: userId)
                        if vm.hasClaimedReward {
                            hasClaimedRewardToday = true   // 👈 tell ResultView about it
                        }
                    }
                } label: {
                    Group {
                        if vm.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                        } else {
                            Text("Claim Reward")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.purple)
                    .cornerRadius(16)
                }
                .disabled(vm.isLoading || vm.hasClaimedReward)
                .padding(.horizontal)
            }
        }
        .padding()
    }
}
