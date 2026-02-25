//
//  NetworkClient.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

import Foundation

// MARK: - Network Client Protocol

/// Generic HTTP client contract.
///
///
protocol NetworkClient: AnyObject {

    /// Performs a GET request and decodes the response.
    ///
    /// - Parameters:
    ///   - url: The fully-qualified request URL.
    ///   - type: The `Decodable` type to decode the response into.
    /// - Returns: The decoded response object.
    /// - Throws: `APIError` on failure.
    func request<T: Decodable>(url: URL, as type: T.Type) async throws -> T
}

// MARK: - URLSession Implementation

/// Lightweight `NetworkClient` backed by `URLSession`.
///
/// Suitable for App Clips (no third-party dependencies) and unit testing.
final class URLSessionNetworkClient: NetworkClient {

    private let session: URLSession
    private let decoder: JSONDecoder

    init(session: URLSession = .shared) {
        self.session = session
        self.decoder = JSONDecoder()
    }

    func request<T: Decodable>(url: URL, as type: T.Type) async throws -> T {
        let data: Data
        let response: URLResponse

        do {
            (data, response) = try await session.data(from: url)
        } catch {
            throw APIError.network(error)
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }

        if AppConfiguration.isLoggingEnabled {
            debugLog(url: url, statusCode: httpResponse.statusCode, dataSize: data.count)
        }

        try validateStatusCode(httpResponse.statusCode)

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw APIError.decodingFailed(error)
        }
    }

    // MARK: - Private

    private func validateStatusCode(_ statusCode: Int) throws {
        switch statusCode {
        case 200...299:
            return
        case 401:
            throw APIError.unauthorized
        case 404:
            throw APIError.notFound
        case 429:
            throw APIError.rateLimited
        case 500...599:
            throw APIError.serverError(statusCode)
        default:
            throw APIError.httpError(statusCode)
        }
    }

    private func debugLog(url: URL, statusCode: Int, dataSize: Int) {
        #if DEBUG || STAGING
        print("📡 [\(statusCode)] \(url.absoluteString) (\(dataSize) bytes)")
        #endif
    }
}
