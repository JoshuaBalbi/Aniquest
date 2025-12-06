//
//  TriviaQuestion.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

// Models/TriviaQuestion.swift
import Foundation

struct TriviaQuestion: Identifiable, Codable {
    var id: String           // Firestore doc ID or UUID
    let question: String
    let correctAnswer: String
    let choices: [String]
    let date: String         // "yyyy-MM-dd"
}

