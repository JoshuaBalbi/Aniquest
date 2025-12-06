import SwiftUI

struct SignUpView: View {
    @State private var email = ""
    @State private var username = ""
    @State private var password = ""
    @State private var errorMessage = ""

    private let userService = FirebaseUserService()

    var body: some View {
        VStack {
            TextField("Email", text: $email)
            TextField("Username", text: $username)
            SecureField("Password", text: $password)

            Button("Create Account") {
                userService.signUp(email: email, password: password, username: username) { result in
                    switch result {
                    case .success: break
                    case .failure(let error):
                        errorMessage = error.localizedDescription
                    }
                }
            }

            Text(errorMessage).foregroundColor(.red)
        }
        .padding()
    }
}
