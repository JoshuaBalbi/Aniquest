//
//  CollectionView.swift
//  AniQuest
//
//  Created by Diego Balbi on 12/6/25.
//

//
//
//import SwiftUI
//
//struct CollectionView: View {
//    let userId: String
//    @StateObject private var viewModel: CollectionViewModel
//    
//    // Filter state
//    @State private var selectedRarity: RarityBand? = nil
//    @State private var sortDescending: Bool = true
//    @State private var searchText: String = ""
//    
//    init(userId: String) {
//        self.userId = userId
//        _viewModel = StateObject(wrappedValue: CollectionViewModel(userId: userId))
//    }
//    
//    private let columns = [
//        GridItem(.flexible(), spacing: 16),
//        GridItem(.flexible(), spacing: 16)
//    ]
//    
//    // MARK: - Filtered & Sorted characters
//    
//    private var filteredCharacters: [SavedCharacter] {
//        var chars = viewModel.characters
//        
//        // Filter by rarity
//        if let rarity = selectedRarity {
//            chars = chars.filter { $0.rarity == rarity }
//        }
//        
//        // Search by name or anime/manga title
//        if !searchText.isEmpty {
//            let q = searchText.lowercased()
//            chars = chars.filter { char in
//                let nameMatch = char.name.lowercased().contains(q)
//                let animeMatch = char.animeTitles.contains { $0.lowercased().contains(q) }
//                return nameMatch || animeMatch
//            }
//        }
//        
//        // Sort by rarity
//        chars.sort {
//            sortDescending
//              ? $0.rarity.sortRank > $1.rarity.sortRank
//              : $0.rarity.sortRank < $1.rarity.sortRank
//        }
//        
//        return chars
//    }
//    
//    var body: some View {
//        ScrollView {
//            VStack(spacing: 16) {
//                filterBar
//                
//                if viewModel.isLoading {
//                    ProgressView("Loading collection…")
//                        .padding(.top, 20)
//                } else if let error = viewModel.errorMessage {
//                    Text(error)
//                        .foregroundColor(.red)
//                        .padding()
//                } else if filteredCharacters.isEmpty {
//                    VStack(spacing: 12) {
//                        Text("No characters match your filters")
//                            .font(.title3.bold())
//                        Text("Try clearing the filters or play a trivia round to earn more characters.")
//                            .font(.subheadline)
//                            .foregroundColor(.secondary)
//                            .multilineTextAlignment(.center)
//                            .padding(.horizontal)
//                    }
//                    .padding(.top, 20)
//                } else {
//                    LazyVGrid(columns: columns, spacing: 16) {
//                        ForEach(filteredCharacters) { character in
//                            characterCard(character)
//                        }
//                    }
//                    .padding(.vertical)
//                }
//            }
//            .padding(.horizontal)
//        }
//        .navigationTitle("Your Collection")
//        .navigationBarTitleDisplayMode(.inline)
//    }
//    
//    // MARK: - Filter Bar
//    
//    private var filterBar: some View {
//        VStack(spacing: 8) {
//            HStack {
//                // Rarity menu
//                Menu {
//                    Button("All Rarities") { selectedRarity = nil }
//                    Divider()
//                    Button("Legendary") { selectedRarity = .legendary }
//                    Button("Rare (High)") { selectedRarity = .rareHigh }
//                    Button("Rare (Mid)") { selectedRarity = .rareMid }
//                    Button("Common (High)") { selectedRarity = .commonHigh }
//                    Button("Common (Mid)") { selectedRarity = .commonMid }
//                    Button("Common (Low)") { selectedRarity = .commonLow }
//                } label: {
//                    HStack {
//                        Text(selectedRarity?.displayName ?? "All Rarities")
//                            .font(.subheadline)
//                        Image(systemName: "chevron.down")
//                            .font(.caption)
//                    }
//                    .padding(.vertical, 6)
//                    .padding(.horizontal, 10)
//                    .background(Color(.systemGray6))
//                    .cornerRadius(10)
//                }
//                
//                Spacer()
//                
//                // Sort toggle
//                Button {
//                    sortDescending.toggle()
//                } label: {
//                    HStack(spacing: 4) {
//                        Image(systemName: sortDescending ? "arrow.down.circle" : "arrow.up.circle")
//                        Text("Rarity")
//                            .font(.subheadline)
//                    }
//                    .padding(.vertical, 6)
//                    .padding(.horizontal, 10)
//                    .background(Color(.systemGray6))
//                    .cornerRadius(10)
//                }
//            }
//            
//            // Search bar
//            TextField("Search by name or anime/manga", text: $searchText)
//                .textFieldStyle(.roundedBorder)
//        }
//        .padding(.top, 12)
//    }
//    
//    // MARK: - Card
//    
//    @ViewBuilder
//    private func characterCard(_ character: SavedCharacter) -> some View {
//        VStack(spacing: 8) {
//            AsyncImage(url: URL(string: character.imageUrl)) { phase in
//                switch phase {
//                case .empty:
//                    ZStack {
//                        Color(.systemGray6)
//                        ProgressView()
//                    }
//                case .success(let image):
//                    image
//                        .resizable()
//                        .scaledToFill()
//                case .failure:
//                    ZStack {
//                        Color(.systemGray6)
//                        Image(systemName: "person.crop.square")
//                            .font(.largeTitle)
//                            .foregroundColor(.secondary)
//                    }
//                @unknown default:
//                    Color(.systemGray6)
//                }
//            }
//            .frame(height: 140)
//            .frame(maxWidth: .infinity)
//            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
//            .overlay(
//                RoundedRectangle(cornerRadius: 14, style: .continuous)
//                    .stroke(borderColor(for: character.rarity), lineWidth: 3)
//            )
//            
//            Text(character.name)
//                .font(.subheadline.bold())
//                .multilineTextAlignment(.center)
//                .lineLimit(2)
//                .minimumScaleFactor(0.8)
//        }
//        .padding(8)
//    }
//    
//    // MARK: - Rarity Color
//    
//    private func borderColor(for rarity: RarityBand) -> Color {
//        switch rarity {
//        case .legendary:
//            return Color.yellow
//        case .rareHigh:
//            return Color.purple
//        case .rareMid:
//            return Color.blue
//        case .commonHigh:
//            return Color.green
//        case .commonMid:
//            return Color.gray
//        case .commonLow:
//            return Color.gray.opacity(0.5)
//        case .none:
//            return Color.clear
//        }
//    }
//}


import SwiftUI

struct CollectionView: View {
    let userId: String
    @StateObject private var viewModel: CollectionViewModel
    
    // Filter state
    @State private var selectedRarity: RarityBand? = nil
    @State private var sortDescending: Bool = true
    @State private var searchText: String = ""
    
    init(userId: String) {
        self.userId = userId
        _viewModel = StateObject(wrappedValue: CollectionViewModel(userId: userId))
    }
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    // MARK: - Filtered & Sorted characters
    
    private var filteredCharacters: [SavedCharacter] {
        var chars = viewModel.characters
        
        // Filter by rarity
        if let rarity = selectedRarity {
            chars = chars.filter { $0.rarity == rarity }
        }
        
        // Search by name or anime/manga title
        if !searchText.isEmpty {
            let q = searchText.lowercased()
            chars = chars.filter { char in
                let nameMatch = char.name.lowercased().contains(q)
                let animeMatch = char.animeTitles.contains { $0.lowercased().contains(q) }
                return nameMatch || animeMatch
            }
        }
        
        // Sort by rarity
        chars.sort {
            sortDescending
                ? $0.rarity.sortRank > $1.rarity.sortRank
                : $0.rarity.sortRank < $1.rarity.sortRank
        }
        
        return chars
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                filterBar
                
                if viewModel.isLoading {
                    ProgressView("Loading collection…")
                        .padding(.top, 20)
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding()
                } else if filteredCharacters.isEmpty {
                    VStack(spacing: 12) {
                        Text("No characters match your filters")
                            .font(.title3.bold())
                        Text("Try clearing the filters or play a trivia round to earn more characters.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .padding(.top, 20)
                } else {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(filteredCharacters) { character in
                            characterCard(character)
                        }
                    }
                    .padding(.vertical)
                }
            }
            .padding(.horizontal)
        }
        .navigationTitle("Your Collection")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Filter Bar
    
    private var filterBar: some View {
        VStack(spacing: 8) {
            HStack {
                // Rarity menu
                Menu {
                    Button("All Rarities") { selectedRarity = nil }
                    Divider()
                    Button("Legendary")     { selectedRarity = .legendary }
                    Button("Rare (High)")   { selectedRarity = .rareHigh }
                    Button("Rare (Mid)")    { selectedRarity = .rareMid }
                    Button("Common (High)") { selectedRarity = .commonHigh }
                    Button("Common (Mid)")  { selectedRarity = .commonMid }
                    Button("Common (Low)")  { selectedRarity = .commonLow }
                } label: {
                    HStack {
                        Text(selectedRarity?.displayName ?? "All Rarities")
                            .font(.subheadline)
                        Image(systemName: "chevron.down")
                            .font(.caption)
                    }
                    .padding(.vertical, 6)
                    .padding(.horizontal, 10)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                }
                
                Spacer()
                
                // Sort toggle
                Button {
                    sortDescending.toggle()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: sortDescending ? "arrow.down.circle" : "arrow.up.circle")
                        Text("Rarity")
                            .font(.subheadline)
                    }
                    .padding(.vertical, 6)
                    .padding(.horizontal, 10)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                }
            }
            
            // Search bar
            TextField("Search by name or anime/manga", text: $searchText)
                .textFieldStyle(.roundedBorder)
        }
        .padding(.top, 12)
    }
    
    // MARK: - Card
    
    @ViewBuilder
    private func characterCard(_ character: SavedCharacter) -> some View {
        NavigationLink {
            CharacterDetailView(savedCharacter: character)
        } label: {
            VStack(spacing: 8) {
                AsyncImage(url: URL(string: character.imageUrl)) { phase in
                    switch phase {
                    case .empty:
                        ZStack {
                            Color(.systemGray6)
                            ProgressView()
                        }
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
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
                .frame(height: 140)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(borderColor(for: character.rarity), lineWidth: 3)
                )
                
                Text(character.name)
                    .font(.subheadline.bold())
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
            }
            .padding(8)
        }
    }
    
    // MARK: - Rarity Color
    
    private func borderColor(for rarity: RarityBand) -> Color {
        switch rarity {
        case .legendary:  return Color.yellow
        case .rareHigh:   return Color.purple
        case .rareMid:    return Color.blue
        case .commonHigh: return Color.green
        case .commonMid:  return Color.gray
        case .commonLow:  return Color.gray.opacity(0.5)
        case .none:       return Color.clear
        }
    }
}
