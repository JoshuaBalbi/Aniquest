//
//  RewardView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import SwiftUI

struct RewardView: View {
    @StateObject private var vm = RewardViewModel()
    
    let score: Int
    let userId: String
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Your Reward")
                .font(.largeTitle.bold())

            Text("Score: \(score)/10")
                .font(.headline)
                .foregroundColor(.secondary)
            
            if let character = vm.rewardedCharacter {
                VStack {
                    AsyncImage(url: character.imageURL) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                        case .success(let img):
                            img.resizable().scaledToFit().frame(width: 200, height: 280)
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
                Text(err).foregroundColor(.red)
            } else {
                Text("Tap the button to claim your reward!")
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Button {
                Task { await vm.claimReward(score: score, userId: userId) }
            } label: {
                Text("Claim Reward")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .cornerRadius(16)
            }
            .padding(.horizontal)
        }
        .padding()
    }
}
