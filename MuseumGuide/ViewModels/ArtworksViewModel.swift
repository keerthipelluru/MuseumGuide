//
//  ArtworksViewModel.swift
//  MuseumGuide
//
//  Created by User on 4/24/26.
//

// transform the data to present it to the view
// calls the networking service

import Combine

@MainActor
class ArtworksViewModel: ObservableObject {

    let networkingService: NetworkingService

    // what data does view need/will update automatically when data changes
    @Published var artworks: [Artwork] = []
    @Published var pagination: Pagination? = nil

    init(networkingService: NetworkingService) {
        self.networkingService = networkingService
    }

    func getArtworks(page: Int = 1) async {

        // call networking service function
        do {
            let result = try await networkingService.getArtworks(page: page)
            artworks = result.data
            pagination = result.pagination
        } catch {
            // catch any errors here
        }

    }

    // api call for next page
    func getNextPage() async {
        guard let currentPage = pagination?.currentPage,
            pagination?.nextURL != nil
        else {
            return
        }
        await getArtworks(page: currentPage + 1)
    }

    // api call for previous page
    func getPreviousPage() async {
        guard let currentPage = pagination?.currentPage,
            pagination?.prevURL != nil
        else {
            return
        }
        await getArtworks(page: currentPage - 1)
    }

}
