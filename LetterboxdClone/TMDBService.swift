//
//  TMDBService.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 08.12.25.
//



import Foundation

struct TMDBService {
    static let shared = TMDBService()
    
    private let apiKey = "f9a2223ca97f143276b55faec3007a46"
    
    private enum TMDBError: Error {
        case badURL
        case badResponse
        case decodingFailed
    }
    
    func searchMovies(query: String) async throws -> [Movie] {
        //https:api.themoviedb.org/3/search/movie?api_key=f9a2223ca97f143276b55faec3007a46&query=aftersun
        
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
                                ?? query
        
        let urlString =
                "https://api.themoviedb.org/3/search/movie?api_key=\(apiKey)&query=\(encodedQuery)"

        guard let url = URL(string: urlString) else {
                    throw TMDBError.badURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw TMDBError.badResponse
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        let decodedResponse = try decoder.decode(MovieSearchResponse.self, from: data)
        
        return decodedResponse.results
    }
    
    func fetchMovieCredits(movieId: Int) async throws -> (cast: [CastMember], crew: [CrewMember]) {
//        https://api.themoviedb.org/3/movie/965150/credits?api_key=f9a2223ca97f143276b55faec3007a46
        
        let urlString = "https://api.themoviedb.org/3/movie/\(movieId)/credits?api_key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            throw TMDBError.badURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw TMDBError.badResponse
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        let creditsResponse = try decoder.decode(MovieCreditsResponse.self, from: data)
        
        return (creditsResponse.cast, creditsResponse.crew)
        
        // Find the director in the crew
//        let director = creditsResponse.crew.first(where: { $0.job == "Director" }) // director object
//        return director?.name
    }
    
    func fetchMovieDetails(movieId: Int) async throws -> MovieDetails {
        // https://api.themoviedb.org/3/movie/965150?api_key=f9a2223ca97f143276b55faec3007a46
        
        let urlString = "https://api.themoviedb.org/3/movie/\(movieId)?api_key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            throw TMDBError.badURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw TMDBError.badResponse
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        return try decoder.decode(MovieDetails.self, from: data)
    }
    
    func fetchMovieTrailer(movieId: Int) async throws -> String? {
        //https://api.themoviedb.org/3/movie/965150/videos?api_key=f9a2223ca97f143276b55faec3007a46
        
        let urlString = "https://api.themoviedb.org/3/movie/\(movieId)/videos?api_key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            throw TMDBError.badURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw TMDBError.badResponse
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        let videoResponse = try decoder.decode(VideoResponse.self, from: data)
        
        // Find first YouTube trailer
        let trailer = videoResponse.results.first(where: { $0.site == "YouTube" && $0.type == "Trailer" })
        return trailer?.key
    }
}


