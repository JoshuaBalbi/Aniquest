//
//  LoginView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authVM: AuthViewModel

    @State private var email = ""
    @State private var password = ""
    @State private var hasAttemptedLogin = false

    var body: some View {
        VStack(spacing: 20) {
            Text("Log In")
                .font(.largeTitle.bold())

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            Button {
                hasAttemptedLogin = true
                authVM.login(
                    email: email.trimmingCharacters(in: .whitespacesAndNewlines),
                    password: password
                )
            } label: {
                Text("Log In")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background((email.isEmpty || password.isEmpty) ? Color.gray.opacity(0.5) : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .disabled(email.isEmpty || password.isEmpty)

            // 👇 Only show error *after* the user has tried to log in
            if hasAttemptedLogin && !authVM.errorMessage.isEmpty {
                Text(authVM.errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            NavigationLink("Create an Account", destination: SignUpView())
                .padding(.top)
        }
        .padding()
        .onAppear {
            // Reset local state when we come back to this screen
            hasAttemptedLogin = false
            authVM.errorMessage = ""
        }
    }
}
