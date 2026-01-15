//
//  Route.swift
//  moviesOefEx
//
//  Created by Anais Broekaert on 15/01/2026.
//

import Foundation

enum Route: Hashable {
    case actorDestination(Actor)
    case directorDestination(Director)
    case movieDestination(Movie)
}
