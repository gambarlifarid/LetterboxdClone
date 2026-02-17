//
//  Movie.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 08.12.25.
//

import Foundation

struct Movie: Decodable, Identifiable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let releaseDate: String
    var director: String?
}

struct MovieDetails: Decodable {
    let id: Int
    let title: String
    let overview: String
    let releaseDate: String
    let backdropPath: String?
    let posterPath: String?
    let runtime: Int?
    let tagline: String?
    let director: String?
    
    let productionCompanies: [ProductionCompany]?
    let productionCountries: [ProductionCountry]?
    let spokenLanguages: [SpokenLanguage]?
    let originalLanguage: String?  // for primary language
}

// Studios
struct ProductionCompany: Decodable, Identifiable {
    let id: Int
    let name: String
}

// Countries
struct ProductionCountry: Decodable {
    let iso31661: String  // Country code like "US", "GB"
    let name: String  // Full name like "United States", "United Kingdom"
}

// Languages
struct SpokenLanguage: Decodable {
    let iso6391: String  // Language code like "en"
    let name: String  // Full name like "English"
}

// For wrapper in search
struct MovieSearchResponse: Decodable {
    let results: [Movie]
}

// Credits wrapper
struct MovieCreditsResponse: Decodable {
    let crew: [CrewMember]
    let cast: [CastMember]
}

// For crew (director)
struct CrewMember: Decodable, Identifiable {
    let id: Int
    let name: String
    let job: String
    let profilePath: String?
}

// For Cast
struct CastMember: Decodable, Identifiable {
    let id: Int
    let name: String
    let character: String
    let profilePath: String?
}

// For Trailer

struct VideoResponse: Decodable {
    let results: [Video]
}

struct Video: Decodable {
    let key: String
    let site: String
    let type: String
}

