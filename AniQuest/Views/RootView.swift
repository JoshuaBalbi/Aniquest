//
//  RootView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import SwiftUI

struct RootView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        NavigationStack {
            if authVM.isLoggedIn {
                HomeView()
            } else {
                LoginView()
            }
        }
    }
}

