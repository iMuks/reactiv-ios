//
//  ShopifyProductDataDTO.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

import Foundation

// MARK: - ShopifyProductDataDTO + Mapper

extension ShopifyProductDataDTO: DomainRepresentable {

    var toDomain: ShopifyProductData {
        ShopifyProductData(
            products: products.map { $0.toDomain }
        )
    }
}

// MARK: - ShopifyProductResponseDTO + Mapper

extension ShopifyProductResponseDTO: DomainRepresentable {

    var toDomain: ShopifyProductDetail {
        product.toDomain
    }
}
