//
//  ShopifyProductDetailDTO.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//
import Foundation

struct ShopifyProductDetailDTO: Decodable {
    let id: Int64
    let title: String
    let handle: String
    let bodyHTML: String?
    let vendor: String
    let productType: String
    let tags: [String]
    let variants: [ShopifyVariantDTO]
    let images: [ShopifyProductImageDTO]
    let publishedAt: String?

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case handle
        case vendor
        case tags
        case variants
        case images
        case bodyHTML = "body_html"
        case productType = "product_type"
        case publishedAt = "published_at"
    }
}
