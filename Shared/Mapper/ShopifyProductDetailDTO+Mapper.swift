//
//  Untitled.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

import Foundation

// MARK: - ShopifyProductDetailDTO + Mapper

extension ShopifyProductDetailDTO: DomainRepresentable {

    var toDomain: ShopifyProductDetail {
        ShopifyProductDetail(
            id: String(id),
            title: title,
            handle: handle,
            bodyHTML: bodyHTML,
            vendor: vendor,
            productType: productType,
            tags: tags,
            variants: variants.map { $0.toDomain },
            images: images.map { $0.toDomain },
            publishedAt: publishedAt
        )
    }
}
