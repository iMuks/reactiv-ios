//
//  ShopifyProductEndPoints.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//
import Foundation

enum ShopifyProductEndPoint {
    /// GET /products.json
    case all

    /// GET /products/{handle}.json
    case single(handle: String)

    /// GET /collections/{collectionHandle}/products.json
    case collection(handle: String)

    // MARK: - Path Components

    private static let collection = "collections"
    private static let products = "products"

    // MARK: - Path
    // Actual API: https://shop.reactivapp.com/products.json?limit=250&page=1
    var path: String {
        switch self {
        case .all:
            return "\(Self.products).json"
        case .single(let handle):
            return "\(Self.products)/\(handle).json"
        case .collection(let handle):
            return "\(Self.collection)/\(handle)/\(Self.products).json"
        }
    }

    // MARK: - URL Construction

    /// Full URL resolved against `AppConfiguration.baseURL`.
    var url: URL {
        AppConfiguration.baseURL.appendingPathComponent(path)
    }

    /// Full URL with query parameters (pagination, filtering).
    func url(queryItems: [URLQueryItem]) -> URL? {
        var components = URLComponents(
            url: AppConfiguration.baseURL.appendingPathComponent(path),
            resolvingAgainstBaseURL: false
        )
        components?.queryItems = queryItems.isEmpty ? nil : queryItems
        return components?.url
    }
}
