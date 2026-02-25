//
//  Untitled.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//
import Foundation

// MARK: - Variant DTO

struct ShopifyVariantDTO: Decodable {
    let id: Int64
    let title: String
    let price: String
    let compareAtPrice: String?
    let sku: String?
    let available: Bool?
    let option1: String?
    let option2: String?
    let option3: String?
    let featuredImage: ShopifyVariantImageDTO?

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case price
        case sku
        case available
        case option1
        case option2
        case option3
        case compareAtPrice = "compare_at_price"
        case featuredImage = "featured_image"
    }
}

// MARK: - Variant Image DTO

/// Decodable representation of a variant's featured image.
struct ShopifyVariantImageDTO: Decodable {
    let src: String?
}
