//
//  NetworkingErrors.swift
//  MuseumGuide
//
//  Created by User on 4/24/26.
//

// enums to throw during API calls

enum NetworkingErrors: Error {
    case invalidURL
    case statusCode
}
