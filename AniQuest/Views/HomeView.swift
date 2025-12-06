import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                NavigationLink("Start Trivia") {
                    TriviaView()
                }
                NavigationLink("Log In") {
                    LoginView()
                }
                NavigationLink("Sign Up") {
                    SignUpView()
                }
            }
            .navigationTitle("AniQuest")
        }
    }
}
