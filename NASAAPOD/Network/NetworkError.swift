//
//  NetworkError.swift
//  NASAAPOD
//
//  Created by Jitisha Azad on 18/12/25.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case networkFailure
    case invalidResponse
    case decodingError
    case rateLimited
    case noImageAvailable
    case invalidDate

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL."
        case .networkFailure:
            return "Network connection failed. Please check your internet."
        case .invalidResponse:
            return "Received invalid data from NASA."
        case .decodingError:
            return "Unable to read data from server."
        case .rateLimited:
            return "NASA API rate limit exceeded. Please try again later."
        case .noImageAvailable:
            return "This APOD does not contain an image."
        case .invalidDate:
            return "Selected date is not valid for APOD."
        }
    }
}
