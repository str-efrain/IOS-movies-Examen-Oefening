//
//  ActorDetailView.swift
//  moviesOefEx
//
//  Created by Anais Broekaert on 15/01/2026.
//

import SwiftUI

struct ActorDetailView: View {
    @Environment(MovieDataStore.self) var movieDS
    var actor: Actor
    var body: some View {
        VStack{
            Text("\(actor.firstName) \(actor.lastName)").font(.title)
            Text(actor.birthday)
            Divider()
            Spacer()
            Text("Movies")
            ForEach(movieDS.getMovies(actor: actor), id: \.self) { movie in
                NavigationLink("\(movie.title)", value: Route.movieDestination(movie))
            }
            Divider()
            Spacer()
            Divider()
            PathView()
        }
    }
}


