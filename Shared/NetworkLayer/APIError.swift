//
//  APIError.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

import Foundation

/// Typed API errors with retry and user-facing message support.
enum APIError: LocalizedError {
    case invalidURL
    case network(Error)
    case invalidResponse
    case unauthorized         // 401
    case notFound             // 404
    case rateLimited          // 429
    case serverError(Int)     // 5xx
    case httpError(Int)       // other non-2xx
    case decodingFailed(Error)
    case unknown(Error)

    // MARK: - User-Facing Description

    var errorDescription: String? {
        switch self {
        case .invalidURL:           return "Invalid URL."
        case .network(let error):   return "Network error: \(error.localizedDescription)"
        case .invalidResponse:      return "Invalid server response."
        case .unauthorized:         return "Unauthorized. Please try again."
        case .notFound:             return "The requested resource was not found."
        case .rateLimited:          return "Too many requests. Please wait a moment."
        case .serverError(let code):return "Server error (\(code)). Please try again later."
        case .httpError(let code):  return "Request failed with status \(code)."
        case .decodingFailed:       return "Unable to process server response."
        case .unknown(let error):   return error.localizedDescription
        }
    }

    // MARK: - Retry Support

    var isRetryable: Bool {
        switch self {
        case .network, .rateLimited, .serverError:
            return true
        default:
            return false
        }
    }

    var isNotFound: Bool {
        if case .notFound = self { return true }
        return false
    }
}
