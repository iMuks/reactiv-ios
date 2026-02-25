//
//  ShopifyProductDataSource.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//
import Foundation

protocol ShopifyProductDataSource: AnyObject {
    func fetchProducts() async throws -> ShopifyProductData
    func fetchProduct(handle: String) async throws -> ShopifyProductDetail
}

class ShopifyProductRemoteDataSource: ShopifyProductDataSource {

    // MARK: - Configuration

    private let client: NetworkClient
    private let pageLimit: Int

    // MARK: - Init

    init(client: NetworkClient = URLSessionNetworkClient(), pageLimit: Int = 250) {
        self.client = client
        self.pageLimit = pageLimit
    }
    
    func fetchProducts() async throws -> ShopifyProductData {
        var allProducts: [ShopifyProductDetail] = []
        var page = 1
        let maxPages = 50

        while page <= maxPages {
            let products = try await fetchPage(page: page)
            allProducts.append(contentsOf: products)

            if products.count < pageLimit {
                break
            }
            page += 1
        }

        return ShopifyProductData(products: allProducts)
    }
    
    func fetchProduct(handle: String) async throws -> ShopifyProductDetail {
        let url = ShopifyProductEndPoint.single(handle: handle).url

        do {
            let dto = try await client.request(url: url, as: ShopifyProductResponseDTO.self)
            return dto.toDomain
        } catch let error as APIError where error.isNotFound {
            throw error
        }
    }
    
    // MARK: - Private

    /// Fetches a single page and maps DTO → Domain.
    private func fetchPage(page: Int) async throws -> [ShopifyProductDetail] {
        let queryItems = [
            URLQueryItem(name: "limit", value: "\(pageLimit)"),
            URLQueryItem(name: "page", value: "\(page)")
        ]
        // url    Foundation.URL    "https://shop.reactivapp.com/products.json?limit=250&page=1"
        guard let url = ShopifyProductEndPoint.all.url(queryItems: queryItems) else {
            throw APIError.invalidURL
        }

        let dto = try await client.request(url: url, as: ShopifyProductDataDTO.self)
        return dto.toDomain.products
    }
}


