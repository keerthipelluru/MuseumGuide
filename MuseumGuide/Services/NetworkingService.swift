//
//  NetworkingService.swift
//  MuseumGuide
//
//  Created by User on 4/24/26.
//

// call API and store the data into the structs
import Foundation

class NetworkingService {

    func getArtworks(page: Int = 1) async throws -> Artworks {

        // make API call
        // add query parameters to get the page number
        // default 1 for the first page
        var apiURL = "https://api.artic.edu/api/v1/artworks"

        guard var urlComponents = URLComponents(string: apiURL) else {
            throw NetworkingErrors.invalidURL

        }

        if page > 1 {
            urlComponents.queryItems = [
                URLQueryItem(name: "page", value: "\(page)")
            ]
        }

        guard let url = urlComponents.url else {
            throw NetworkingErrors.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        // check response code

        let artworks = try JSONDecoder().decode(Artworks.self, from: data)

        return artworks
    }

}
