//
//  PersistenceController.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 21.01.26.
//

import CoreData

class PersistenceController {
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    
    init() {
        container = NSPersistentContainer(name: "LetterboxdClone")
        container.loadPersistentStores { description, error in
            if let error = error {
                fatalError("Unable to load persistent stores: \(error)")
            }
        }
    }
    
    var context: NSManagedObjectContext {
        container.viewContext
    }
    
    // Save or update a movie
    func saveMovie(movieId: Int, title: String, posterPath: String?, isWatched: Bool, isLiked: Bool, isWatchlisted: Bool, rating: Double) {
        // Check if movie already exists
        let fetchRequest: NSFetchRequest<WatchedMovie> = WatchedMovie.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "movieId == %d", movieId)
        
        do {
            let results = try context.fetch(fetchRequest)
            let movie: WatchedMovie
            
            if let existingMovie = results.first {
                // Update existing
                movie = existingMovie
            } else {
                // Create new
                movie = WatchedMovie(context: context)
                movie.movieId = Int64(movieId)
                movie.title = title
                movie.posterPath = posterPath
            }
            
            // Update states
            movie.isWatched = isWatched
            movie.isLiked = isLiked
            movie.isWatchlisted = isWatchlisted
            movie.rating = rating
            
            try context.save()
        } catch {
            print("Error saving movie: \(error)")
        }
    }

    // Fetch a movie by ID
    func fetchMovie(movieId: Int) -> WatchedMovie? {
        let fetchRequest: NSFetchRequest<WatchedMovie> = WatchedMovie.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "movieId == %d", movieId)
        
        do {
            let results = try context.fetch(fetchRequest)
            return results.first
        } catch {
            print("Error fetching movie: \(error)")
            return nil
        }
    }
    
    func fetchWatchlistedMovies() -> [WatchedMovie] {
        let fetchRequest: NSFetchRequest<WatchedMovie> = WatchedMovie.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "isWatchlisted == true")
        
        do {
            return try context.fetch(fetchRequest)
        } catch {
            print("Error fetching watchlisted movies: \(error)")
            return []
        }
    }
    
    // For the Bar Graph
    func fetchAllRatings() -> [Double] {
        let fetchRequest: NSFetchRequest<WatchedMovie> = WatchedMovie.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "rating > 0")  // Only movies with ratings
        
        do {
            let movies = try context.fetch(fetchRequest)
            return movies.compactMap { $0.rating }  // Returns array like [4.0, 3.5, 5.0, 2.0]
        } catch {
            return []
        }
    }
}
