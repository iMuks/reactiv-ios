//
//  ProductCard.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import SwiftUI

struct ProductCard: View {
    let product: ShopifyProductDetail

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            RemoteImage(url: product.primaryImageURL)
                .frame(maxWidth: .infinity)
                .aspectRatio(1, contentMode: .fit)
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(product.vendor)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                Text(product.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                Text(product.priceRange)
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }
        }
        .padding(.bottom, 8)
    }
}
