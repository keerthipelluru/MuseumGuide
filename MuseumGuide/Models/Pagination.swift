//
//  Pagination.swift
//  MuseumGuide
//
//  Created by User on 4/24/26.
//

// stores pagination info from api call

struct Pagination: Codable {
    let total: Int
    let limit: Int
    let offset: Int
    let totalPages: Int
    let currentPage: Int
    let prevURL: String?
    let nextURL: String?

    enum CodingKeys: String, CodingKey {
        case total
        case limit
        case offset
        case totalPages = "total_pages"
        case currentPage = "current_page"
        case prevURL = "prev_url"
        case nextURL = "next_url"
    }
}
