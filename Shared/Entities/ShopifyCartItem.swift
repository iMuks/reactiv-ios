//
//  CartItem.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import Foundation

struct ShopifyCartItem: Identifiable, Equatable {
    var id: String { variant.id }

    let product: ShopifyProductDetail
    let variant: ShopifyVariant
    var quantity: Int

    var lineTotal: Decimal {
        variant.price * Decimal(quantity)
    }

    var formattedLineTotal: String {
        Self.currencyFormatter.string(from: lineTotal as NSDecimalNumber)
            ?? "$\(lineTotal)"
    }

    static func == (lhs: ShopifyCartItem, rhs: ShopifyCartItem) -> Bool {
        lhs.variant.id == rhs.variant.id && lhs.quantity == rhs.quantity
    }

    private static let currencyFormatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = "CAD"
        f.currencySymbol = "$"
        return f
    }()
}
