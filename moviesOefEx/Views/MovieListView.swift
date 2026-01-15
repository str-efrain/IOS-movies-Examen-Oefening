//
//  MovieListView.swift
//  moviesOefEx
//
//  Created by Anais Broekaert on 15/01/2026.
//

import SwiftUI

struct MovieListView: View {
    @Environment(MovieDataStore.self) var movieDS
    @Environment(PathStore.self) var pathStore
    @State var loading = true
    @State var selectedMovie: Movie?
    var body: some View {
        @Bindable var pathStore = pathStore
        VStack {
            if loading {
                ProgressView("Loading")
            } else {
                NavigationStack(path: $pathStore.path) {
                    List(movieDS.getMovies(), id: \.self, selection: $selectedMovie) { movie in
                        NavigationLink(value: Route.movieDestination(movie)) {
                            VStack(alignment: .leading) {
                                Text(movie.title).font(.title)
                                Text(movie.description)
                            }
                        }
                    }.navigationDestination(for: Route.self) { route in
                        switch route {
                            case let .actorDestination(actor):
                                ActorDetailView(actor: actor)
                            case let .directorDestination(director):
                                DirectorDetailView(director: director)
                            case let .movieDestination(movie):
                                MovieDetailView(movie: movie)
                        }
                    }
                }
            }
        }.task {
            await movieDS.loadData()
            loading = false
        }
    }
}

#Preview {
    MovieListView()
}
