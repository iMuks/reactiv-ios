//
//  ShopifyClipRouteStore.swift
//  ShopifyClip-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import Foundation
import Observation

// MARK: - Deep Link Destination

enum ShopifyDeepLink: Equatable {
    case catalog
    case product(handle: String)
}

// MARK: - Route Store

@MainActor
@Observable
final class ShopifyClipRouteStore {

    // MARK: - Deep Link

    /// Pending deep link from invocation URL (consumed once by ContentView).
    var pendingDeepLink: ShopifyDeepLink?

    // MARK: - Shared Navigation State

    /// Selected product — set by HomeView on tap, read by DetailsView.
    ///
    /// existing enum pattern exactly.
    var selectedProduct: ShopifyProductDetail?

    // MARK: - Init

    public init() {}

    // MARK: - URL Handling

    /// Parses an App Clip invocation URL into a typed deep link.
    ///
    /// Called from `ShopifyClip_iOSApp.handleUserActivity(_:)`.
    ///
    /// Recognized patterns:
    /// - `/collections/all`     → `.catalog`
    /// - `/product/{handle}`    → `.product(handle:)`
    /// - `/products/{handle}`   → `.product(handle:)` (Shopify plural form)
    func handleInvocationURL(_ url: URL) {
        guard let host = url.host,
              host == AppConfiguration.expectedHost else {
            return
        }

        let parts = url.pathComponents.filter { $0 != "/" }

        switch parts {
        case ["collections", "all"]:
            pendingDeepLink = .catalog

        case let p where p.count == 2 && (p[0] == "product" || p[0] == "products"):
            let handle = p[1]
            guard !handle.isEmpty else { return }
            pendingDeepLink = .product(handle: handle)

        default:
            break
        }
    }

    /// Consumes the pending deep link (one-shot).
    @discardableResult
    func consumeDeepLink() -> ShopifyDeepLink? {
        let link = pendingDeepLink
        pendingDeepLink = nil
        return link
    }
}
