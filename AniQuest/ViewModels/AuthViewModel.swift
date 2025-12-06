import Foundation
import FirebaseAuth
import FirebaseFirestore

class AuthViewModel: ObservableObject {
    @Published var user: UserProfile?
    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String = ""

    private let auth = Auth.auth()
    private let db = Firestore.firestore()

    init() {
        listenToAuthState()
    }

    // MARK: - Auth Listener
    func listenToAuthState() {
        auth.addStateDidChangeListener { _, firebaseUser in
            if let firebaseUser = firebaseUser {
                self.fetchUserProfile(uid: firebaseUser.uid)
            } else {
                self.user = nil
                self.isLoggedIn = false
            }
        }
    }

    // MARK: - Sign Up
    func signUp(email: String, password: String, username: String) {
        errorMessage = ""

        auth.createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                self.errorMessage = error.localizedDescription
                return
            }

            guard let uid = result?.user.uid else { return }

            let profile: [String: Any] = [
                "email": email,
                "username": username,
                "totalScore": 0
            ]

            self.db.collection("users").document(uid).setData(profile) { error in
                if let error = error {
                    self.errorMessage = error.localizedDescription
                } else {
                    self.fetchUserProfile(uid: uid)
                }
            }
        }
    }

    // MARK: - Login
    func login(email: String, password: String) {
        errorMessage = ""

        auth.signIn(withEmail: email, password: password) { _, error in
            if let error = error {
                self.errorMessage = error.localizedDescription
            }
        }
    }

    // MARK: - Logout
    func logout() {
        try? auth.signOut()
        self.user = nil
        self.isLoggedIn = false
    }

    // MARK: - Fetch Firestore User
    private func fetchUserProfile(uid: String) {
        db.collection("users").document(uid).getDocument { snapshot, error in
            if let data = snapshot?.data(),
               let email = data["email"] as? String,
               let username = data["username"] as? String,
               let totalScore = data["totalScore"] as? Int {

                self.user = UserProfile(
                    id: uid,
                    email: email,
                    username: username,
                    totalScore: totalScore
                )

                self.isLoggedIn = true
            }
        }
    }
}
