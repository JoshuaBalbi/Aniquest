//
//  SettingsView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import SwiftUI
import FirebaseFirestore

struct SettingsView: View {
    @EnvironmentObject var authVM: AuthViewModel

    @State private var newUsername = ""
    @State private var showUsernameField = false

    @State private var musicEnabled = false
    @State private var soundEnabled = false

    var body: some View {
        NavigationView {
            Form {
                // ACCOUNT SECTION
                Section(header: Text("Account")) {

                    Button("Change Username") {
                        withAnimation {
                            showUsernameField.toggle()
                        }
                    }

                    if showUsernameField {
                        VStack(alignment: .leading, spacing: 10) {
                            TextField("New username", text: $newUsername)
                                .textFieldStyle(RoundedBorderTextFieldStyle())

                            Button("Save Username") {
                                changeUsername()
                            }
                            .disabled(newUsername.isEmpty)
                        }
                        .padding(.vertical, 4)
                    }

                    Button(role: .destructive) {
                        authVM.logout()
                    } label: {
                        Text("Log Out")
                    }
                }

                // PREFERENCES SECTION (future)
                Section(header: Text("Preferences")) {
                    Toggle("Music", isOn: $musicEnabled)
                    Toggle("Sound Effects", isOn: $soundEnabled)

                    NavigationLink("Theme (Coming Soon)") {
                        Text("Theme customization will go here.")
                            .font(.title)
                            .padding()
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }

    // MARK: - Update Username in Firestore
    private func changeUsername() {
        guard let uid = authVM.user?.id else { return }

        let db = Firestore.firestore()
        db.collection("users").document(uid).updateData([
            "username": newUsername
        ]) { error in
            if error == nil {
                authVM.refreshUserProfile()
                newUsername = ""
                showUsernameField = false
            }
        }
    }
}
