//
//  Artwork.swift
//  MuseumGuide
//
//  Created by User on 4/24/26.
//

// struct to match the JSON data from the api so we can parse through it
// to create custom keys, use Coding Keys
// are there any optional values?

struct Artworks: Codable {
    // each element of data is a specific artwork piece
    let pagination: Pagination
    let data: [Artwork]
}

struct Artwork: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String?
    let artistTitles: [String]

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description
        case artistTitles = "artist_titles"
    }

}
