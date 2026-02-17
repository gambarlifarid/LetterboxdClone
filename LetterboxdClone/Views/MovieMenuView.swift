//
//  MovieMenuView.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 19.01.26.
//

import SwiftUI

struct MovieMenuView: View {
    let movieDetails: MovieDetails
    private let persistence = PersistenceController.shared
    
    @State private var rating: Double = 0  // 0-5, with 0.5 increments
    
    @Environment(\.dismiss) var dismiss
    
    @State private var isWatched = false
    @State private var isLiked = false
    @State private var isWatchlisted = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Title and year
            VStack(spacing: 4) {
                Text(movieDetails.title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text(String(movieDetails.releaseDate.prefix(4)))
                    .foregroundColor(.gray)
                    .font(.subheadline)
            }
            .padding(.vertical, 20)
            
            // Three action buttons
            HStack(spacing: 0) {
                // Logged
                Button(action: {
                    isWatched.toggle()
                    saveMovieState()
                }) {
                    VStack(spacing: 8) {
                        Image(systemName: "eye.fill")
                            .font(.system(size: 40))
                            .foregroundColor(isWatched ? .green : .gray)
                        Text("Logged")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity)
                }
                
                // Liked
                Button(action: {
                    isLiked.toggle()
                    saveMovieState()
                }) {
                    VStack(spacing: 8) {
                        Image(systemName: "heart.fill")
                            .font(.system(size: 40))
                            .foregroundColor(isLiked ? .orange : .gray)
                        Text("Liked")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity)
                }
                
                // Watchlist
                Button(action: {
                    isWatchlisted.toggle()
                    saveMovieState()
                }) {
                    VStack(spacing: 8) {
                        Image(systemName: "clock.fill")
                            .font(.system(size: 40))
                            .foregroundColor(isWatchlisted ? .blue : .gray)
                        Text("Watchlist")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .padding(.vertical, 30)
            
            // Divider
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(height: 1)
            
            ratingSection
            
            // Divider
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(height: 1)
            
            Spacer()
        }
        .background(Color(red: 0.15, green: 0.18, blue: 0.22))
        .onAppear {
            loadMovieState()
        }
    }
    
    
    private func loadMovieState() {
        if let savedMovie = persistence.fetchMovie(movieId: movieDetails.id) {
            isWatched = savedMovie.isWatched
            isLiked = savedMovie.isLiked
            isWatchlisted = savedMovie.isWatchlisted
            rating = savedMovie.rating
        }
    }
    
    private func saveMovieState() {
        persistence.saveMovie(
            movieId: movieDetails.id,
            title: movieDetails.title,
            posterPath: movieDetails.posterPath,
            isWatched: isWatched,
            isLiked: isLiked,
            isWatchlisted: isWatchlisted,
            rating: rating
        )
    }
    
    
    // STAR RATING VIEW - Simple tap-based system
    private var ratingSection: some View {
        VStack(spacing: 16) {
            Text(rating > 0 ? "Rated" : "Rate")
                .foregroundColor(.white)
                .font(.subheadline)
            
            HStack(spacing: 12) {
                ForEach(1...5, id: \.self) { star in
                    starButton(for: star)
                }
            }
        }
        .padding(.vertical, 30)
    }

    private func starButton(for position: Int) -> some View {
        Button(action: {
            updateRating(for: position)
        }) {
            Image(systemName: starIcon(for: position))
                .font(.system(size: 36))
                .foregroundColor(starColor(for: position))
        }
    }

    private func starIcon(for position: Int) -> String {
        let filled = Double(position) <= rating
        let halfFilled = Double(position) - 0.5 == rating
        
        if filled {
            return "star.fill"
        } else if halfFilled {
            return "star.leadinghalf.filled"
        } else {
            return "star"
        }
    }

    private func starColor(for position: Int) -> Color {
        return Double(position) <= rating || Double(position) - 0.5 == rating ? .green : Color.gray.opacity(0.4)
    }

    private func updateRating(for position: Int) {
        // Cycle through: full star -> half star -> clear
        if rating == Double(position) {
            rating = Double(position) - 0.5  // Tap full star -> half star
        } else if rating == Double(position) - 0.5 {
            rating = 0  // Tap half star -> clear
        } else {
            rating = Double(position)  // New star -> full star
        }
        saveMovieState()
    }
}



#Preview {
    MovieMenuView(movieDetails: MovieDetails(
        id: 1,
        title: "Aftersun",
        overview: "Sample overview",
        releaseDate: "2022-10-21",
        backdropPath: nil,
        posterPath: nil,
        runtime: 101,
        tagline: nil,
        director: nil,
        productionCompanies: nil,
        productionCountries: nil,
        spokenLanguages: nil,
        originalLanguage: nil
    ))
    .preferredColorScheme(.dark)
}
