//
//  ShopifyProductServiceDispatch.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//
class ShopifyProductServiceDispatch: ShopifyProductRepository {
    
    private var remoteDataSource: ShopifyProductDataSource
    
    init(remoteDataSource: ShopifyProductRemoteDataSource = ShopifyProductRemoteDataSource()) {
        self.remoteDataSource = remoteDataSource
    }
    
    func fetchProducts() async throws -> ShopifyProductData {
        try await remoteDataSource.fetchProducts()
    }
    
    func fetchProduct(handle: String) async throws -> ShopifyProductDetail {
        try await remoteDataSource.fetchProduct(handle: handle)
    }
}
