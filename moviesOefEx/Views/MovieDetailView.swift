//
//  MovieDetailView.swift
//  moviesOefEx
//
//  Created by Anais Broekaert on 15/01/2026.
//

import SwiftUI

struct MovieDetailView: View {
    var movie: Movie
    var body: some View {
        VStack {
            Text(movie.title)
            Text(movie.description)
            Divider()
            Spacer()
            Text("Actors").bold()
            ForEach(movie.actors, id: \.self) { actor in
                NavigationLink("\(actor.firstName) \(actor.lastName)", value: Route.actorDestination(actor))
            }
            Divider()
        
            Text("Director").bold()
            NavigationLink("\(movie.director.firstName) \(movie.director.lastName)", value: Route.directorDestination(movie.director))
            Spacer()
            Divider()
            
            PathView()
        }
    }
}

