//
//  WatchlistView.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 22.01.26.
//

import SwiftUI

struct WatchlistView: View {
    @State private var watchlistedMovies: [WatchedMovie] = []
    private let persistence = PersistenceController.shared
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(watchlistedMovies, id: \.movieId) { movie in
                    NavigationLink(destination: MovieDetailView(movieId: Int(movie.movieId))) {
                        if let posterPath = movie.posterPath {
                            AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)")) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 85, height: 130)
                                    .clipped()
                                    .cornerRadius(5)
                            } placeholder: {
                                Rectangle()
                                    .fill(Color.gray)
                                    .frame(width: 85, height: 130)
                                    .cornerRadius(5)
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .background(Color.letterboxdBackground)
        .onAppear {
            loadWatchlist()
        }
    }
    
    private func loadWatchlist() {
        watchlistedMovies = persistence.fetchWatchlistedMovies()
    }
}

#Preview {
    WatchlistView()
        .preferredColorScheme(.dark)
}
