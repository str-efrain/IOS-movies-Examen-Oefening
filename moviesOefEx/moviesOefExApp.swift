//
//  moviesOefExApp.swift
//  moviesOefEx
//
//  Created by Anais Broekaert on 15/01/2026.
//

import SwiftUI

@main
struct moviesOefExApp: App {
    @State var movieDS = MovieDataStore()
    @State var pathStore = PathStore()
    var body: some Scene {
        WindowGroup {
            ContentView().environment(movieDS).environment(pathStore)
        }
    }
}
