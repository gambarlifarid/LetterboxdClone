//
//  SearchView.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 08.12.25.
//

import SwiftUI

struct SearchView: View {
    @State private var vm = MovieSearchViewModel()
    
    @FocusState private var isSearchFieldFocused: Bool
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                // FIXED - Black section
                header
        
                if vm.query.isEmpty && !isSearchFieldFocused {
                    BrowseContentView()
                } else if vm.query.isEmpty && isSearchFieldFocused {
                    Color.letterboxdBackground
                            .ignoresSafeArea()
                } else {
                    ScrollView {
                        ForEach(vm.results) { movie in
                            NavigationLink(destination: MovieDetailView(movieId: movie.id)) {
                                HStack(spacing: 12) {
                                    if let posterPath = movie.posterPath {
                                        
                                        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)")) { image in
                                            
                                            image
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 60)
                                                .cornerRadius(5)
                                        } placeholder: {
                                            ProgressView()
                                        }
                                    }
                                    
                                    let releaseYear = movie.releaseDate.prefix(4)
                                    
                                    
                                    Text(
                                            """
                                            \(Text(movie.title)
                                                .font(.headline)
                                                .foregroundColor(.white))\
                                            \(Text(" \(releaseYear)\(movie.director != nil ? ", directed by " : "")")
                                                .font(.subheadline)
                                                .foregroundColor(.gray))\
                                            \(Text(movie.director ?? "")
                                                .font(.subheadline)
                                                .foregroundColor(Color(red: 0.45, green: 0.48, blue: 0.52))
                                                .fontWeight(.semibold))
                                            """
                                    )
                                    .lineLimit(3)
                                    .multilineTextAlignment(.leading)
                                    
                                    Spacer()
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                            }
                            
                            Divider()
                        }
                        
                    }
                    .background(Color.letterboxdBackground)
                }
                
            }
            .onChange(of: vm.query) { oldValue, newValue in
                if !newValue.isEmpty {
                    Task {
                        await vm.search()
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
    }
    
    
    private var header: some View {
        VStack(spacing: 12) {
            let shouldShowFocusedStyle = isSearchFieldFocused || !vm.query.isEmpty
            
            if !shouldShowFocusedStyle {
                Text("Search")
                    .font(.title2)
                    .fontWeight(.bold)
            }
            
            HStack {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(shouldShowFocusedStyle ? Color(red: 0.45, green: 0.48, blue: 0.52) : .white.opacity(0.7))
                    
                    ZStack(alignment: .leading) {
                        // Placeholder text
                        if vm.query.isEmpty {
                            Text("Find films, cast + crew, members, reviews...")
                                .foregroundColor(shouldShowFocusedStyle ? Color(red: 0.45, green: 0.48, blue: 0.52) : .white.opacity(0.8))
                                .lineLimit(1)
                                .allowsHitTesting(false)
                        }
                        // Actual TextField
                        TextField("", text: $vm.query)
                            .foregroundStyle(shouldShowFocusedStyle ? Color.black : Color.white)
                            .focused($isSearchFieldFocused)
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(shouldShowFocusedStyle ? Color.white : Color(red: 0.45, green: 0.48, blue: 0.52))
                .cornerRadius(10)
                
                if shouldShowFocusedStyle {
                    Button("Cancel") {
                        isSearchFieldFocused = false
                        vm.query = ""
                    }
                    .foregroundColor(Color(red: 0.45, green: 0.48, blue: 0.52))
                    .font(.body)
                }
            }
        }
        .padding()
        .background(Color.black)
    }
    
}

#Preview {
    SearchView()
}
