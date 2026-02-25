//
//  ShopifyProductDetail.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//
import Foundation

struct ShopifyProductDetail: Identifiable, Equatable, Hashable {
    let id: String
    let title: String
    let handle: String
    let bodyHTML: String?
    let vendor: String
    let productType: String
    let tags: [String]
    let variants: [ShopifyVariant]
    let images: [ShopifyProductImage]
    let publishedAt: String?

    // MARK: - Equatable & Hashable

    static func == (lhs: ShopifyProductDetail, rhs: ShopifyProductDetail) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    // MARK: - Computed Properties

    /// The primary display image URL.
    var primaryImageURL: URL? {
        images.first?.url
    }

    /// Formatted price range string (e.g. "$24.99" or "$24.99 – $49.99").
    var priceRange: String {
        let prices = variants.map(\.price)
        guard let min = prices.min() else { return "N/A" }
        let max = prices.max() ?? min
        let minStr = Self.currencyFormatter.string(from: min as NSDecimalNumber) ?? "$\(min)"
        if min == max {
            return minStr
        }
        let maxStr = Self.currencyFormatter.string(from: max as NSDecimalNumber) ?? "$\(max)"
        return "\(minStr) – \(maxStr)"
    }

    /// Plain-text description stripped of HTML tags.
    var bodyText: String {
        guard let html = bodyHTML else { return "" }
        return html
            .replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
            .replacingOccurrences(of: "&nbsp;", with: " ")
            .replacingOccurrences(of: "&amp;", with: "&")
            .replacingOccurrences(of: "&lt;", with: "<")
            .replacingOccurrences(of: "&gt;", with: ">")
            .replacingOccurrences(of: "&#39;", with: "'")
            .replacingOccurrences(of: "&quot;", with: "\"")
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Available option names derived from variant option positions (e.g. ["Size", "Color"]).
    var optionNames: [String] {
        guard let first = variants.first else { return [] }
        var names: [String] = []
        if first.option1 != nil { names.append("Size") }
        if first.option2 != nil { names.append("Color") }
        if first.option3 != nil { names.append("Style") }
        return names
    }

    /// Unique values for a given option position (1-indexed).
    func optionValues(at position: Int) -> [String] {
        var seen = Set<String>()
        var values: [String] = []
        for variant in variants {
            let value: String?
            switch position {
            case 1: value = variant.option1
            case 2: value = variant.option2
            case 3: value = variant.option3
            default: value = nil
            }
            if let v = value, !seen.contains(v) {
                seen.insert(v)
                values.append(v)
            }
        }
        return values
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
