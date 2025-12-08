//
//  HomeView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

//import SwiftUI
//
//struct HomeView: View {
//    @EnvironmentObject var authVM: AuthViewModel
//    @State private var showingSettings = false
//
//    var body: some View {
//        NavigationStack {
//            VStack {
//
//                VStack(spacing: 24) {
//                    // 👇 NEW – profile picture
//                    if let urlString = authVM.user?.profileImageUrl,
//                       let url = URL(string: urlString) {
//                        AsyncImage(url: url) { phase in
//                            switch phase {
//                            case .empty:
//                                ProgressView()
//                            case .success(let image):
//                                image
//                                    .resizable()
//                                    .scaledToFill()
//                            case .failure:
//                                Image(systemName: "person.circle.fill")
//                                    .resizable()
//                                    .scaledToFill()
//                            @unknown default:
//                                Image(systemName: "person.circle.fill")
//                                    .resizable()
//                                    .scaledToFill()
//                            }
//                        }
//                        .frame(width: 200, height: 200)
//                        .clipShape(Circle())
//                        .overlay(
//                            Circle()
//                                .stroke(Color.purple, lineWidth: 3)
//                        )
//                        .shadow(radius: 5)
//                    } else {
//                        // Placeholder if no profile picture set yet
//                        Image(systemName: "person.circle.fill")
//                            .resizable()
//                            .scaledToFill()
//                            .frame(width: 90, height: 90)
//                            .foregroundColor(.purple.opacity(0.7))
//                    }
//                    // Welcome text – centered, slightly higher
//                    VStack(spacing: 6) {
//                        Text("Welcome,")
//                            .font(.title2)
//                            .fontWeight(.medium)
//
//                        Text(authVM.user?.username ?? "User")
//                            .font(.largeTitle.bold())
//                            .multilineTextAlignment(.center)
//                    }
//                    
//                    Spacer().frame(height: 200)
//
//                    // Pretty, centered Start Trivia button
//                    NavigationLink {
//                        TriviaView()
//                    } label: {
//                        Text("Start Trivia")
//                            .font(.title2.bold())
//                            .foregroundColor(.white)
//                            .frame(width: 220, height: 60)
//                            .background(
//                                LinearGradient(
//                                    colors: [Color.blue, Color.purple],
//                                    startPoint: .leading,
//                                    endPoint: .trailing
//                                )
//                            )
//                            .cornerRadius(18)
//                            .shadow(color: Color.blue.opacity(0.3),
//                                    radius: 10, x: 0, y: 4)
//                    }
//                    .buttonStyle(.plain)
//                    
//                    // 👇 New: My Collection
//                    if let user = authVM.user {
//                        NavigationLink {
//                            CollectionView(userId: user.id)
//                        } label: {
//                            Text("My Collection")
//                                .font(.headline)
//                                .foregroundColor(.purple)
//                                .frame(width: 220, height: 48)
//                                .background(Color(.systemGray6))
//                                .cornerRadius(14)
//                        }
//                    } else {
//                        Text("Log in to view your collection.")
//                            .font(.footnote)
//                            .foregroundColor(.secondary)
//                    }
//                }
//
//                Spacer() // leaves some space below, keeps layout balanced
//            }
//            .frame(maxWidth: .infinity, maxHeight: .infinity)
//            .padding()
//            // Remove "Home" title but keep nav bar (for gear button)
//            .navigationTitle("")
//            .navigationBarTitleDisplayMode(.inline)
//            .toolbar {
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    Button {
//                        showingSettings = true
//                    } label: {
//                        Image(systemName: "gearshape.fill")
//                            .font(.title2)
//                    }
//                }
//            }
//            .sheet(isPresented: $showingSettings) {
//                SettingsView()
//                    .environmentObject(authVM)
//            }
//        }
//    }
//}


import SwiftUI

struct HomeView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @State private var showingSettings = false
    @State private var didAppear = false   // for subtle animations
    

    private var rarityBorderColor: Color {
        let rarityString = authVM.user?.profileRarity ?? ""
        let rarity = RarityBand(from: rarityString)
        return rarity.color
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Soft background gradient – subtle, not distracting
                LinearGradient(
                    colors: [
                        Color(.systemBackground),
                        Color.purple.opacity(0.06)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack {
                    Spacer().frame(height: 32)
                    
                    // MARK: - Avatar + Welcome
                    VStack(spacing: 20) {
                        profileAvatar
                            .scaleEffect(didAppear ? 1.0 : 0.95)
                            .opacity(didAppear ? 1.0 : 0)
                            .animation(
                                .spring(response: 0.6, dampingFraction: 0.8),
                                value: didAppear
                            )
                        
                        VStack(spacing: 6) {
                            Text("Welcome,")
                                .font(.title2)
                                .fontWeight(.medium)
                                .foregroundStyle(.secondary)
                            
                            Text(authVM.user?.username ?? "User")
                                .font(.largeTitle.bold())
                                .multilineTextAlignment(.center)
                                .minimumScaleFactor(0.8)
                        }
                    }
                    
                    Spacer()
                    
                    // MARK: - Buttons at Bottom
                    VStack(spacing: 14) {
                        // Start Trivia (unchanged behavior)
                        NavigationLink {
                            TriviaView()
                        } label: {
                            Text("Start Trivia")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, minHeight: 60)
                                .background(
                                    LinearGradient(
                                        colors: [Color.blue, Color.purple],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .cornerRadius(18)
                                .shadow(color: Color.blue.opacity(0.3),
                                        radius: 10, x: 0, y: 4)
                        }
                        .buttonStyle(.plain)
                        
                        // My Collection (unchanged behavior)
                        if let user = authVM.user {
                            NavigationLink {
                                CollectionView(userId: user.id)
                            } label: {
                                Text("My Collection")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity, minHeight: 48)
                                    .background(
                                        LinearGradient(
                                            colors: [Color.blue, Color.purple],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    ).cornerRadius(18)
                                    .shadow(color: Color.blue.opacity(0.3),
                                            radius: 10, x: 0, y: 4)
                            }
                        } else {
                            Text("Log in to view your collection.")
                                .font(.footnote)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer().frame(height: 32)
                }
            }
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingSettings = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
                    .environmentObject(authVM)
            }
            .onAppear {
                didAppear = true
            }
        }
    }
    
    // MARK: - Profile Avatar View
    
    @ViewBuilder
    private var profileAvatar: some View {
        if let urlString = authVM.user?.profileImageUrl,
           let url = URL(string: urlString) {
            ZStack {
                // Outer glow ring
                Circle()
                    .stroke(
                        rarityBorderColor.opacity(0.5),
                        lineWidth: 10
                    )
                    .blur(radius: 6)
                    .opacity(0.8)
                
                // Solid rarity ring
                Circle()
                    .stroke(rarityBorderColor, lineWidth: 5)
                
                // Inner white ring for separation
                Circle()
                    .stroke(Color.white, lineWidth: 3)
                
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(width: 160, height: 160)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 160, height: 160)
                            .clipShape(Circle())
                    case .failure:
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 160, height: 160)
                            .foregroundColor(.purple.opacity(0.7))
                            .clipShape(Circle())
                    @unknown default:
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 160, height: 160)
                            .foregroundColor(.purple.opacity(0.7))
                            .clipShape(Circle())
                    }
                }
            }
            .frame(width: 180, height: 180)
            .shadow(color: rarityBorderColor.opacity(0.4),
                    radius: 10, x: 0, y: 6)
        } else {
            // Placeholder if no profile picture set yet
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.purple.opacity(0.2), Color.blue.opacity(0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                Circle()
                    .stroke(rarityBorderColor, lineWidth: 4)
                
                Image(systemName: "person.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.purple.opacity(0.8))
            }
            .frame(width: 160, height: 160)
            .shadow(color: rarityBorderColor.opacity(0.3),
                    radius: 8, x: 0, y: 4)
        }
    }
}
