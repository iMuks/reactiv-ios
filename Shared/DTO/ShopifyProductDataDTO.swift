//
//  ShopifyProductDataDTO.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

import Foundation

// MARK: - Product List Response DTO

/// Decodable envelope for `GET /products`.
///
/// Mirrors the JSON structure: `{ "products": [...] }`
/// This is a pure data container — no business logic.
struct ShopifyProductDataDTO: Decodable {
    let products: [ShopifyProductDetailDTO]
}

// MARK: - Single Product Response DTO

/// Decodable envelope for `GET /products/{handle}`.
///
/// Mirrors the JSON structure: `{ "product": { ... } }`
struct ShopifyProductResponseDTO: Decodable {
    let product: ShopifyProductDetailDTO
}
