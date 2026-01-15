//
//  MovieDataStore.swift
//  Movies
//
//  Created by Dirk Hostens on 04/12/2023.
//

import Foundation

@Observable
class MovieDataStore {
    private var movies = Movies()
    
    init(){
        
       
    }
    
    func getMovies() -> [Movie] {
        return movies.movies
    }
    
    func getMovies(actor: Actor) -> [Movie] {
        return getMovies().filter { movie in
            movie.actors.contains(actor)
        }
    }
    
    func getMovies(director: Director) -> [Movie] {
        return getMovies().filter { movie in
            movie.director == director
        }
    }
    
    func getACtors(director: Director) -> [Actor] {
        var actors: [Actor] = []
        for movie in getMovies(director: director) {
            actors.append(contentsOf: movie.actors)
        }
        return actors
        
    }
    
    private func sort() {
        movies.movies = movies.movies.sorted(by: { m1, m2 in
            m1.title < m2.title
        })
    }
    
    func loadData() async {
        //simulate async call
        do {
            print("⏳ Simulating 2-second load delay...")
            try await Task.sleep(for: .seconds(2)) // Simulate long load
            movies = try load("movies.json")
            // sort
            sort()
            print("✅ Data loaded successfully.")
            
        } catch {
            print("❌ Failed to load uurrooster:", error)
            //movies is lege array
            movies.movies = []
        }
    }
}
