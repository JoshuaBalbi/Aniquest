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
//                Spacer()   // push content toward vertical center
//
//                VStack(spacing: 24) {
//                    // Welcome text – centered & nicer hierarchy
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
//                }
//
//                Spacer()   // keep everything centered vertically
//            }
//            .frame(maxWidth: .infinity, maxHeight: .infinity)
//            .padding()
//            .navigationTitle("Home")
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

    var body: some View {
        NavigationStack {
            VStack {
                // Push greeting a bit down from the very top
                Spacer().frame(height: 60)

                VStack(spacing: 24) {
                    // Welcome text – centered, slightly higher
                    VStack(spacing: 6) {
                        Text("Welcome,")
                            .font(.title2)
                            .fontWeight(.medium)

                        Text(authVM.user?.username ?? "User")
                            .font(.largeTitle.bold())
                            .multilineTextAlignment(.center)
                    }
                    
                    Spacer().frame(height: 200)

                    // Pretty, centered Start Trivia button
                    NavigationLink {
                        TriviaView()
                    } label: {
                        Text("Start Trivia")
                            .font(.title2.bold())
                            .foregroundColor(.white)
                            .frame(width: 220, height: 60)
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
                }

                Spacer() // leaves some space below, keeps layout balanced
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
            // Remove "Home" title but keep nav bar (for gear button)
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
        }
    }
}
