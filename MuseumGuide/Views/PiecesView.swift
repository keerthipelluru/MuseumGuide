//
//  ContentView.swift
//  MuseumGuide
//
//  Created by User on 4/24/26.
//

import SwiftUI

struct PiecesView: View {

    @StateObject var viewModel: ArtworksViewModel
    init() {
        _viewModel = StateObject(
            wrappedValue: ArtworksViewModel(
                networkingService: NetworkingService()
            )
        )
    }

    var body: some View {
        NavigationStack {
            VStack {
                // table with the data
                List(viewModel.artworks) { artwork in
                    Text(artwork.title)

                }

                // Button to go to next page
                Button("Next") {
                    Task {
                        await viewModel.getNextPage()
                    }

                }
                .disabled(viewModel.pagination?.nextURL == nil)

                // Button to go to previous page
                Button("Previous") {
                    Task {
                        await viewModel.getPreviousPage()
                    }

                }
                .disabled(viewModel.pagination?.prevURL == nil)
            }
            .navigationTitle("Art Institute of Chicago")
            .task {
                await viewModel.getArtworks()
            }
        }

    }
}

#Preview {
    PiecesView()
}
