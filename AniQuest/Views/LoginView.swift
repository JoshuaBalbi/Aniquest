import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""

    private let userService = FirebaseUserService()

    var body: some View {
        VStack {
            TextField("Email", text: $email)
            SecureField("Password", text: $password)

            Button("Log In") {
                userService.login(email: email, password: password) { result in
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
