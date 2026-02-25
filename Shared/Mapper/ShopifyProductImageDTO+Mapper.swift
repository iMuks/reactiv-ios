//
//  Untitled.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

import Foundation

// MARK: - ShopifyProductImageDTO + Mapper

extension ShopifyProductImageDTO: DomainRepresentable {

    var toDomain: ShopifyProductImage {
        ShopifyProductImage(
            id: String(id),
            url: URL(string: src),
            width: width,
            height: height,
            alt: alt
        )
    }
}
