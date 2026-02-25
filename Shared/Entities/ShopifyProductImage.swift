import Foundation

// MARK: - Shopify Product Image (Domain)

/// Domain model for a product image.
///
/// Unlike the DTO, the `src` string is pre-parsed into a `URL?`
/// so views don't need to handle string-to-URL conversion.
struct ShopifyProductImage: Identifiable, Hashable {
    let id: String
    let url: URL?
    let width: Int?
    let height: Int?
    let alt: String?
}
