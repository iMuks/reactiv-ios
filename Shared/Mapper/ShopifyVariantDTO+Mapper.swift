//
//  Untitled.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

import Foundation

// MARK: - ShopifyVariantDTO + Mapper

extension ShopifyVariantDTO: DomainRepresentable {

    var toDomain: ShopifyVariant {
        ShopifyVariant(
            id: String(id),
            title: title,
            price: Decimal(string: price) ?? 0,
            compareAtPrice: compareAtPrice.flatMap { Decimal(string: $0) },
            sku: sku,
            isAvailable: available ?? true,
            option1: option1,
            option2: option2,
            option3: option3,
            featuredImageURL: featuredImage?.src.flatMap { URL(string: $0) }
        )
    }
}
