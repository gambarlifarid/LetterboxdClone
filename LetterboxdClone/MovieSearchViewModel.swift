//
//  MovieSearchViewModel.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 08.12.25.
//

import Foundation

@Observable
@MainActor
class MovieSearchViewModel {
    enum SearchStatus {
        case idle
        case searching
        case success
        case failed(error: Error)
    }

    private(set) var status: SearchStatus = .idle

    var query: String = ""
    var results: [Movie] = []

    func search() async {
        guard !query.isEmpty else { return }
        
        status = .searching

        do {
            results = try await TMDBService.shared.searchMovies(query: query)
            
            for index in results.indices {
                guard index < results.count else { continue }  // Safety check
                
                let credits = try await TMDBService.shared.fetchMovieCredits(movieId: results[index].id)
                let director = credits.crew.first(where: { $0.job == "Director" })?.name  // Extract director from crew
                
                guard index < results.count else { continue }
                results[index].director = director
            }
            
            status = .success
        } catch {
            status = .failed(error: error)
            print("Search error: \(error)")
        }
    }
}


