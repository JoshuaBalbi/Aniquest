//
//  AniQuestApp.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/5/25.
//

import SwiftUI
import Firebase

@main
struct AniQuestApp: App {
    @StateObject var authVM = AuthViewModel()

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authVM)
        }
    }
}
