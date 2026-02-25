//
//  ShopifyProductRepository.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

protocol ShopifyProductRepository: AnyObject {
    func fetchProducts() async throws -> ShopifyProductData
    func fetchProduct(handle: String) async throws -> ShopifyProductDetail
}
