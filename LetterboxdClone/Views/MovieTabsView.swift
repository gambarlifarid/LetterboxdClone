//
//  MovieTabsView.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 13.01.26.
//

import SwiftUI

struct MovieTabsView: View {
    @Bindable var vm: MovieDetailViewModel
    @State private var selectedTab: MovieTab = .cast
    
    enum MovieTab: String, CaseIterable {
        case cast = "Cast"
        case crew = "Crew"
        case details = "Details"
        case genres = "Genres"
        case releases = "Releases"
    }
    
    var body: some View {
        CustomTabBar(selectedTab: $selectedTab, horizontalPadding: 13, verticalPadding: 8)
        
        Group {
            switch selectedTab {
            case .cast:
                castList
            case .crew:
                crewList
            case .details:
                detailsContent
            case .genres:
                Text("Genres - Coming soon")
            case .releases:
                Text("Releases - Coming soon")
            }
        }
        .padding(.top, 16)
    }
    
    
    private var castList: some View {
            VStack(spacing: 0) {
                ForEach(vm.cast.prefix(10)) { castMember in
                    HStack(spacing: 12) {
                        if let profilePath = castMember.profilePath {
                            AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w200\(profilePath)")) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
//                                    .clipShape(Circle())
                                    .cornerRadius(15)
                            } placeholder: {
                                Rectangle()
                                    .fill(Color.gray)
                                    .frame(width: 60, height: 60)
                                    .cornerRadius(15)
                            }
                        } else {
                            Rectangle()
                                .fill(Color(white: 0.25))
                                .frame(width: 60, height: 60)
                                .cornerRadius(15)
                                .overlay(
                                    Image(systemName: "person.fill")
                                        .foregroundColor(.gray)
                                        .font(.title2)
                                )
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(castMember.name)
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Text(castMember.character)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    
                    Divider()
                }
            }
        }
    
    private var crewList: some View {
        VStack(spacing: 0) {
            ForEach(vm.crew.prefix(10)) { crewMember in
                HStack(spacing: 12) {
                    if let profilePath = crewMember.profilePath {
                        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w200\(profilePath)")) { image in
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
//                                    .clipShape(Circle())
                                .cornerRadius(15)
                        } placeholder: {
                            Rectangle()
                                .fill(Color.gray)
                                .frame(width: 60, height: 60)
                                .cornerRadius(15)
                        }
                    } else {
                        Rectangle()
                            .fill(Color(white: 0.25))
                            .frame(width: 60, height: 60)
                            .cornerRadius(15)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .foregroundColor(.gray)
                                    .font(.title2)
                            )
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(crewMember.name)
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        Text(crewMember.job)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                
                Divider()
            }
        }
    }
    
    private var detailsContent: some View {
        VStack(alignment: .leading) {
            
            if let companies = vm.movieDetails?.productionCompanies, !companies.isEmpty {
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("STUDIOS")
                        .font(.caption)
                        .foregroundColor(.gray)
                        .padding(.horizontal, 16)
                    
                    Divider()
                    
                    ForEach(companies) { company in
                        HStack {
                            Text(company.name)
                                .foregroundColor(Color.letterboxdText)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        
                        Divider()
                    }
                }
            }
            
            
            // COUNTRIES
            if let countries = vm.movieDetails?.productionCountries, !countries.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    Text("COUNTRIES")
                        .font(.caption)
                        .foregroundColor(.gray)
                        .padding(.horizontal, 16)
                    
                    ForEach(countries, id: \.iso31661) { country in
                        HStack {
                            Text(country.name)
                                .foregroundColor(Color.letterboxdText)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        
                        Divider()
                    }
                }
            }
            
            // PRIMARY LANGUAGE
            if let primaryLang = vm.movieDetails?.originalLanguage {
                VStack(alignment: .leading, spacing: 12) {
                    Text("PRIMARY LANGUAGE")
                        .font(.caption)
                        .foregroundColor(.gray)
                        .padding(.horizontal, 16)
                    
                    HStack {
                        Text(primaryLang.uppercased())  // Shows code like "EN"
                            .foregroundColor(Color.letterboxdText)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    
                    Divider()
                }
            }
            
        }
        
    }
}

#Preview {
    MovieTabsView(vm: {
        let vm = MovieDetailViewModel()
        vm.cast = [
            CastMember(id: 1, name: "Paul Mescal", character: "Calum", profilePath: nil),
            CastMember(id: 2, name: "Frankie Corio", character: "Sophie", profilePath: nil)
        ]
        
        vm.crew = [
            CrewMember(id: 1, name: "Adele Romanski", job: "Producer", profilePath: nil),
            CrewMember(id: 2, name: "Charlotte Wells", job: "Director", profilePath: nil)
        ]
        return vm
    }())
    .preferredColorScheme(.dark)
}
