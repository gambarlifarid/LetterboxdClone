//
//  MovieDetailView.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 01.01.26.
//

import SwiftUI

struct MovieDetailView: View {
    @State private var vm = MovieDetailViewModel()
    
    @Environment(\.dismiss) var dismiss
    @State private var showStickyHeader = false
    
    @State private var showMenu = false
    
    let movieId: Int
    
    var body: some View {
        Group {
            if let movieDetails = vm.movieDetails {
                ZStack {
                    ScrollView {
                        VStack(spacing: 5) {
                            if let backdropPath = movieDetails.backdropPath {
                                GeometryReader { geo in
                                    let offsetY = geo.frame(in: .global).minY
                                    
                                    let overscroll = max(offsetY, 0)
                                    let scrolledDown = max(-offsetY, 0)
                                    
                                    let baseScale: CGFloat = 1.2
                                    let zoomOut = max(baseScale - min(scrolledDown / 400, baseScale - 1.0), 1.0)
                                    let zoomIn  = 1.0 + min(overscroll / 300, 0.18)
                                    
                                    let scale = zoomOut * zoomIn
                                    
                                    AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w1280\(backdropPath)")) { image in
                                        image
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: geo.size.width, height: 300 + overscroll)
                                            .offset(y: -overscroll)
                                            .scaleEffect(scale, anchor: .top)
                                            .clipped()
                                            .overlay(
                                                LinearGradient(
                                                    colors: [.clear, Color.letterboxdBackground],
                                                    startPoint: .center,
                                                    endPoint: .bottom
                                                )
                                            )
                                    } placeholder: {
                                        Rectangle()
                                            .fill(Color.gray)
                                            .frame(height: 300 + overscroll)
                                    }
                                    
                                }
                                .frame(minHeight: 300)
                            }
                            
                            GeometryReader { titleGeo in
                                HStack(spacing: 16) {
                                    
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text(movieDetails.title)
                                            .font(.title)
                                            .foregroundColor(.white)
                                        
                                        let releaseYear = movieDetails.releaseDate.prefix(4)
                                        
                                        Text("\(releaseYear) \(vm.director != nil ? "· DIRECTED BY" : "")")
                                            .font(.caption)
                                            .foregroundColor(Color.letterboxdText)
                                            .textCase(.uppercase)
                                        
                                        if let director = vm.director {
                                            Text(director)
                                                .font(.title3)
                                                .foregroundColor(.white)
                                        }
                                        
                                        HStack {
                                            Button {
                                                if let trailerKey = vm.trailerKey {
                                                    let youtubeURL = URL(string: "https://www.youtube.com/watch?v=\(trailerKey)")!
                                                    UIApplication.shared.open(youtubeURL)
                                                }
                                            } label: {
                                                HStack {
                                                    Image(systemName: "play.fill")
                                                    
                                                    Text("TRAILER")
                                                }
                                                .padding(.horizontal, 7)
                                                .padding(.vertical, 4)
                                                .foregroundStyle(.white)
                                                .font(.subheadline)
                                                .background(Color(red: 0.45, green: 0.48, blue: 0.52))
                                                .cornerRadius(9)
                                                .lineLimit(1)
                                            }
                                            
                                            
                                            if let runtime = movieDetails.runtime {
                                                Text("\(runtime) mins")
                                                    .foregroundColor(Color.letterboxdText)
                                            }
                                        }
                                        
                                    }
                                    
                                    Spacer()
                                    
                                    // COVER
                                    if let posterPath = movieDetails.posterPath {
                                        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)")) { image in
                                            image
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: 120)
                                                .clipped()
                                                .cornerRadius(5)
                                        } placeholder: {
                                            Rectangle()
                                                .fill(Color.gray)
                                                .frame(width: 120, height: 180)
                                        }
                                    }
                                    
                                }
                                .padding(.horizontal, 13)
                                .padding(.top, 13)
                                .onChange(of: titleGeo.frame(in: .global).minY) { oldValue, newValue in
                                    
                                    showStickyHeader = newValue < 100
                                    print("showStickyHeader: \(showStickyHeader), position: \(newValue)")
                                    
                                }
                            }
                            .frame(height: 200)
                            
                            // Tagline and Description
                            VStack(alignment: .leading, spacing: 10) {
                                if let tagline = movieDetails.tagline {
                                    Text(tagline)
                                }
                                
                                Text(movieDetails.overview)
                                    .font(.subheadline)
                            }
                            .foregroundColor(Color.letterboxdText)
                            .padding(.horizontal, 13)
                            .padding(.bottom, 13)
                            
                            if let savedMovie = PersistenceController.shared.fetchMovie(movieId: movieDetails.id),
                               savedMovie.isWatched,
                               savedMovie.rating > 0 {
                                HStack() {
                                    Text("You've logged this film")
                                        .foregroundColor(.white)
                                    
                                    HStack(spacing: 2) {
                                        ForEach(1...5, id: \.self) { star in
                                            Image(systemName: starIcon(for: star, rating: savedMovie.rating))
                                                .foregroundColor(.green)
                                                .font(.caption)
                                        }
                                    }
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color(red: 0.45, green: 0.48, blue: 0.52))
                                .cornerRadius(8)
                                .padding(.horizontal, 13)
                            }
                            
                            Divider()
                            
                            MovieTabsView(vm: vm)
                                .padding(.top, 13)
                        }
                        .frame(maxWidth: UIScreen.main.bounds.width)
                        
                    }
                    .navigationBarBackButtonHidden(true)
                    .ignoresSafeArea(edges: .top)
                    .background(Color.letterboxdBackground)
                    
                    
                    // Black header bar (fades in when scrolling)
                        if showStickyHeader {
                            VStack {
                                HStack {
                                    Spacer()
                                    Text(movieDetails.title)
                                        .font(.headline)
                                        .foregroundColor(.white)
                                    Spacer()
                                }
                                .frame(height: 60)
                                .background(Color.black)
                                
                                Spacer()
                            }
                        }
                        
                        // Buttons (always in same position, backgrounds change)
                        VStack {
                            HStack {
                                Button(action: {
                                    dismiss()
                                }) {
                                    Image(systemName: "chevron.left")
                                        .foregroundColor(.white)
                                        .padding(10)
                                        .background(showStickyHeader ? Color.clear : Color.black.opacity(0.5))
                                        .clipShape(Circle())
                                }
                                .padding(.leading)
                                
                                Spacer()
                                
                                Button(action: {
                                    showMenu = true
                                }) {
                                    Image(systemName: "ellipsis")
                                        .foregroundColor(.white)
                                        .padding(10)
                                        .background(showStickyHeader ? Color.clear : Color.black.opacity(0.5))
                                        .clipShape(Circle())
                                }
                                .padding(.trailing)
                            }
                            .padding(.top, 12)
                            
                            Spacer()
                        }
                        .sheet(isPresented: $showMenu) {
                            if let movieDetails = vm.movieDetails {
                                MovieMenuView(movieDetails: movieDetails)
                                    .presentationDetents([.medium])
                            }
                        }
                    
                    
                }
            } else {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .task {
            await vm.loadDetails(movieId: movieId)
        }
    }
    
    
    private var castList: some View {
        VStack(spacing: 0) {
            ForEach(vm.cast.prefix(10)) { castMember in  // Show first 10
                HStack(spacing: 12) {
                    // Profile photo
                    if let profilePath = castMember.profilePath {
                        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w200\(profilePath)")) { image in
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                        } placeholder: {
                            Circle()
                                .fill(Color.gray)
                                .frame(width: 60, height: 60)
                        }
                    } else {
                        // Default icon if no photo
                        Circle()
                            .fill(Color(white: 0.25))
                            .frame(width: 60, height: 60)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .foregroundColor(.gray)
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
    
    private func starIcon(for position: Int, rating: Double) -> String {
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

    private func starColor(for position: Int, rating: Double) -> Color {
        return Double(position) <= rating || Double(position) - 0.5 == rating ? .green : Color.gray.opacity(0.4)
    }
    
}

#Preview {
    MovieDetailView(movieId: 965150)
        .preferredColorScheme(.dark)
}
