//
//  AlamofireNetworkClient.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

import Foundation
import Alamofire  // Uncomment when adding to the main app target

// MARK: - Alamofire Implementation

/// `NetworkClient` backed by Alamofire for the main Reactiv-iOS app.
///
/// Swap in via dependency injection:
/// ```swift
/// let dataSource = ShopifyProductRemoteDataSource(
///     client: AlamofireNetworkClient()
/// )
/// ```
///
/// Uses the same `NetworkClient` protocol as `URLSessionNetworkClient`,
/// so no call sites need to change.


final class AlamofireNetworkClient: NetworkClient {

    private let session: Session
    private let decoder: JSONDecoder

    init(session: Session = AF) {
        self.session = session
        self.decoder = JSONDecoder()
    }

    func request<T: Decodable>(url: URL, as type: T.Type) async throws -> T {
        do {
            let response = try await session
                .request(url, method: .get)
                .validate(statusCode: 200..<300)
                .serializingDecodable(T.self, decoder: decoder)
                .value
            return response
        } catch let afError as AFError {
            throw mapAFError(afError)
        } catch {
            throw APIError.unknown(error)
        }
    }

    // MARK: - Error Mapping

    private func mapAFError(_ error: AFError) -> APIError {
        switch error {
        case .responseValidationFailed(let reason):
            if case .unacceptableStatusCode(let code) = reason {
                switch code {
                case 401: return .unauthorized
                case 404: return .notFound
                case 429: return .rateLimited
                case 500...599: return .serverError(code)
                default: return .httpError(code)
                }
            }
            return .invalidResponse

        case .responseSerializationFailed:
            return .decodingFailed(error)

        case .sessionTaskFailed(let underlying):
            return .network(underlying)

        default:
            return .unknown(error)
        }
    }
}


// MARK: - Usage Guide
//
// To activate the Alamofire implementation:
//
// 1. Ensure Alamofire is added to the main app target (SPM / CocoaPods)
// 2. Uncomment `import Alamofire` at the top
// 3. Uncomment the `AlamofireNetworkClient` class above
// 4. Inject it into the data source:
//
//    let client = AlamofireNetworkClient()
//    let dataSource = ShopifyProductRemoteDataSource(client: client)
//    let dispatch = ShopifyProductServiceDispatch(remoteDataSource: dataSource)
//
// For the App Clip target, continue using URLSessionNetworkClient
// (no third-party dependencies, smaller binary).
