import Foundation

struct UserProfile: Identifiable, Codable {
    var id: String
    let email: String
    let username: String
    let totalScore: Int
}
