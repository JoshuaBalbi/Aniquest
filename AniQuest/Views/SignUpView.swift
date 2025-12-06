//
//  SignUpView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import SwiftUI

struct SignUpView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @Environment(\.dismiss) var dismiss

    @State private var email = ""
    @State private var username = ""
    @State private var password = ""
    @State private var hasAttemptedSignUp = false

    var body: some View {
        VStack(spacing: 20) {
            Text("Sign Up")
                .font(.largeTitle.bold())

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)

            TextField("Username", text: $username)
                .textFieldStyle(.roundedBorder)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            Button {
                hasAttemptedSignUp = true
                authVM.signUp(
                    email: email.trimmingCharacters(in: .whitespacesAndNewlines),
                    password: password,
                    username: username.trimmingCharacters(in: .whitespacesAndNewlines)
                )
            } label: {
                Text("Create Account")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        (email.isEmpty || username.isEmpty || password.isEmpty)
                        ? Color.gray.opacity(0.5)
                        : Color.green
                    )
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .disabled(email.isEmpty || username.isEmpty || password.isEmpty)

            if hasAttemptedSignUp && !authVM.errorMessage.isEmpty {
                Text(authVM.errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
        }
        .padding()
        .onAppear {
            hasAttemptedSignUp = false
            authVM.errorMessage = ""
        }
        // 👇 Auto-close Sign Up when logged in
        .onChange(of: authVM.isLoggedIn) { loggedIn in
            if loggedIn {
                dismiss()
            }
        }
    }
}
