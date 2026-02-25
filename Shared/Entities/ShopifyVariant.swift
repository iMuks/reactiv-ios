import Foundation

// MARK: - Shopify Variant (Domain)

/// Domain model for a purchasable variant of a product (e.g. size/color combination).
///
/// Unlike the DTO, prices are stored as `Decimal` for safe arithmetic,
/// and availability defaults to `true` rather than being an optional Bool.
struct ShopifyVariant: Identifiable, Hashable {
    let id: String
    let title: String
    let price: Decimal
    let compareAtPrice: Decimal?
    let sku: String?
    let isAvailable: Bool
    let option1: String?
    let option2: String?
    let option3: String?
    let featuredImageURL: URL?

    // MARK: - Computed Properties

    /// Formatted display price (e.g. "$29.99").
    var formattedPrice: String {
        Self.currencyFormatter.string(from: price as NSDecimalNumber)
            ?? "$\(price)"
    }

    /// Formatted compare-at price for strikethrough display.
    var formattedCompareAtPrice: String? {
        guard let compareAt = compareAtPrice, compareAt > price else { return nil }
        return Self.currencyFormatter.string(from: compareAt as NSDecimalNumber)
    }

    /// Human-readable option summary (e.g. "Large / Blue").
    var optionSummary: String {
        [option1, option2, option3]
            .compactMap { $0 }
            .joined(separator: " / ")
    }

    // MARK: - Shared Formatter

    private static let currencyFormatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = "CAD"
        f.currencySymbol = "$"
        return f
    }()
}
