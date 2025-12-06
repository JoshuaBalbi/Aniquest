//
//  HomeView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import SwiftUI

struct HomeView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                Text("Welcome, \(authVM.user?.username ?? "User")!")
                    .font(.title.bold())

                NavigationLink("Start Trivia") {
                    TriviaView()
                }
                .buttonStyle(.borderedProminent)

                Button("Log Out") {
                    authVM.logout()
                }
                .foregroundColor(.red)

                Spacer()
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}
