//
//  MovieDetailViewModel.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 06.01.26.
//

import Foundation

@Observable
@MainActor
class MovieDetailViewModel {
    enum DetailStatus {
        case idle
        case loading
        case success
        case failed(error: Error)
    }

    private(set) var status: DetailStatus = .idle

    var movieDetails: MovieDetails?
    var cast: [CastMember] = []
    var crew: [CrewMember] = []
    var trailerKey: String?
    
    var director: String? {
        crew.first(where: { $0.job == "Director" })?.name
    }

    func loadDetails(movieId: Int) async {
        if case .loading = status { return }
        
        status = .loading

        do {
            movieDetails = try await TMDBService.shared.fetchMovieDetails(movieId: movieId)
            
            let credits = try await TMDBService.shared.fetchMovieCredits(movieId: movieId)
            cast = credits.cast
            crew = credits.crew
            
            trailerKey = try await TMDBService.shared.fetchMovieTrailer(movieId: movieId)
            
            status = .success
        } catch {
            status = .failed(error: error)
        }
    }
}
