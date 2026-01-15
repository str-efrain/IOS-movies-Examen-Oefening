//
//  PathView.swift
//  moviesOefEx
//
//  Created by Anais Broekaert on 15/01/2026.
//

import SwiftUI

struct PathView: View {
    @Environment(PathStore.self) var pathStore
    var body: some View {
        VStack{
        Text("Overview NavigationStack")
            ForEach(pathStore.path.enumerated(), id: \.offset) { index, pathElement in
                VStack{
                    switch pathElement {
                    case let .actorDestination(pathElement):
                        Button {
                            pathStore.path = Array(pathStore.path.prefix(index+1))
                        } label: {
                            Text("\(pathElement.firstName) \(pathElement.lastName)")
                        }
                    case let .movieDestination(pathElement):
                        Button {
                            pathStore.path = Array(pathStore.path.prefix(index+1))
                        } label: {
                            Text("\(pathElement.title)")
                        }
                    case let .directorDestination(pathElement):
                        Button {
                            pathStore.path = Array(pathStore.path.prefix(index+1))
                        } label: {
                            Text("\(pathElement.firstName) \(pathElement.lastName)")
                        }
                    }
                }
            }
            Button("Clear") {
                pathStore.path = [Route]()
            }
        }
        
    }
}
