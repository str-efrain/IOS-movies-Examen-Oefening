//
//  DirectorDetailView.swift
//  moviesOefEx
//
//  Created by Anais Broekaert on 15/01/2026.
//

import SwiftUI

struct DirectorDetailView: View {
    @Environment(MovieDataStore.self) var movieDS
    var director: Director
    var body: some View {
        VStack{
            Text(director.firstName + " " + director.lastName).font(.title)
            Divider()
            Spacer()
            Text("Movies directed").bold()
            ForEach(movieDS.getMovies(director: director), id: \.self) { movie in
                NavigationLink("\(movie.title)", value: Route.movieDestination(movie))
            }
            Divider()
            Text("Actors worked with")
            ForEach(movieDS.getACtors(director: director), id: \.self) { actor in
                NavigationLink("\(actor.firstName) \(actor.lastName)", value: Route.actorDestination(actor))
            }
            Spacer()
            Divider()
            PathView()
        }
    }
}

