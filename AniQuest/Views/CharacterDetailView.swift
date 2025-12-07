//
//  CharacterDetailView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//


import SwiftUI

struct CharacterDetailView: View {
    let savedCharacter: SavedCharacter
    @StateObject private var viewModel: CharacterDetailViewModel
    @EnvironmentObject var authVM: AuthViewModel          // 👈 NEW
        
    @State private var isSavingProfile = false            // 👈 NEW
    @State private var saveErrorMessage: String? = nil    // 👈 NEW
    
    init(savedCharacter: SavedCharacter) {
        self.savedCharacter = savedCharacter
        _viewModel = StateObject(
            wrappedValue: CharacterDetailViewModel(characterId: savedCharacter.characterId)
        )
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                headerSection
                
                if viewModel.isLoading {
                    ProgressView("Loading details…")
                        .padding(.top, 20)
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding(.top, 10)
                } else if let record = viewModel.record {
                    infoSection(record: record)
                } else {
                    Text("No extra info available.")
                        .foregroundColor(.secondary)
                        .padding(.top, 10)
                }
            }
            .padding()
        }
        .navigationTitle(savedCharacter.name)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Header (photo + name)
    
    private var headerSection: some View {
        VStack(spacing: 12) {
            AsyncImage(url: URL(string: savedCharacter.imageUrl)) { phase in
                switch phase {
                case .empty:
                    ZStack {
                        Color(.systemGray6)
                        ProgressView()
                    }
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                case .failure:
                    ZStack {
                        Color(.systemGray6)
                        Image(systemName: "person.crop.square")
                            .font(.largeTitle)
                            .foregroundColor(.secondary)
                    }
                @unknown default:
                    Color(.systemGray6)
                }
            }
            .frame(height: 220)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(borderColor(for: savedCharacter.rarity), lineWidth: 4)
            )
            
            Text(savedCharacter.name)
                .font(.title.bold())
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
    
    @ViewBuilder
    private func infoSection(record: CharacterRecord) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            
            // Anime / Manga Title
            if let title = record.mainTitle, !title.isEmpty {
                HStack {
                    Image(systemName: "film")
                    Text(title)
                        .font(.headline)
                }
            }
            
            // Gender / Age / Birthday chips (ViewBuilder SAFE)
            let chips = buildChips(from: record)
            
            if !chips.isEmpty {
                HStack(spacing: 6) {
                    ForEach(chips, id: \.self) { chip in
                        Text(chip)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                    }
                }
            }
            
            // Description
            if let desc = record.description, !desc.isEmpty {
                Text("Description")
                    .font(.headline)
                    .padding(.top, 8)
                
                Text(cleanDescription(desc))
                    .font(.body)
                    .foregroundColor(.primary)
            }

            // 👇 NEW – Set as profile picture button
            setProfileButton
                .padding(.top, 16)

            if let msg = saveErrorMessage {
                Text(msg)
                    .font(.footnote)
                    .foregroundColor(.red)
            }

            
        }
    }

    
    // MARK: - Helpers
    
    private func borderColor(for rarity: RarityBand) -> Color {
        switch rarity {
        case .legendary:  return .yellow
        case .rareHigh:   return .purple
        case .rareMid:    return .blue
        case .commonHigh: return .green
        case .commonMid:  return .gray
        case .commonLow:  return .gray.opacity(0.5)
        case .none:       return .clear
        }
    }
    
    private func formattedBirthday(record: CharacterRecord) -> String? {
        guard let month = record.birthMonth,
              let day = record.birthDay else { return nil }
        
        var comps = DateComponents()
        comps.day = day
        comps.month = month
        
        let calendar = Calendar.current
        guard let date = calendar.date(from: comps) else { return nil }
        
        let f = DateFormatter()
        f.dateFormat = "MMM d"
        return f.string(from: date)
    }
    
    /// Quick cleanup for AniList BBCode-ish descriptions
    private func cleanDescription(_ text: String) -> String {
        text
            .replacingOccurrences(of: "<br>", with: "\n")
            .replacingOccurrences(of: "<br />", with: "\n")
            .replacingOccurrences(of: "[i]", with: "")
            .replacingOccurrences(of: "[/i]", with: "")
            .replacingOccurrences(of: "[b]", with: "")
            .replacingOccurrences(of: "[/b]", with: "")
    }
    
    private func buildChips(from record: CharacterRecord) -> [String] {
        var chips: [String] = []
        
        if let gender = record.gender, !gender.isEmpty {
            chips.append(gender)
        }
        if let age = record.age, !age.isEmpty {
            chips.append("Age \(age)")
        }
        if let birthday = formattedBirthday(record: record) {
            chips.append(birthday)
        }
        
        return chips
    }
    
    private var isCurrentProfilePicture: Bool {
        authVM.user?.profileCharacterId == savedCharacter.characterId
    }

    private var setProfileButton: some View {
        Button {
            saveErrorMessage = nil
            isSavingProfile = true
            
            Task {
                do {
                    try await authVM.setProfileCharacter(from: savedCharacter)
                } catch {
                    await MainActor.run {
                        saveErrorMessage = "Failed to set profile picture: \(error.localizedDescription)"
                    }
                }
                
                await MainActor.run {
                    isSavingProfile = false
                }
            }
        } label: {
            HStack {
                if isSavingProfile {
                    ProgressView()
                        .tint(.white)
                }
                Text(isCurrentProfilePicture ? "Current Profile Picture" : "Set as Profile Picture")
                    .font(.subheadline.bold())
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(isCurrentProfilePicture ? Color.gray : Color.purple)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .disabled(isSavingProfile || isCurrentProfilePicture)
    }

}
