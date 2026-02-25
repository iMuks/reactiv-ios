//
//  ShopifyProductViewModel.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import Foundation
import Observation
import SwiftUI

@Observable
final class ShopifyProductViewModel {

    // MARK: - Load State

    enum LoadState {
        case idle
        case loading
        case loaded
        case error(String)
    }

    // MARK: - Published State

    private(set) var loadState: LoadState = .idle
    private(set) var products: [ShopifyProductDetail] = []
    var searchText: String = ""
    private(set) var cartItems: [ShopifyCartItem] = []

    // MARK: - Dependencies

    private let repository: ShopifyProductRepository
    private var productsByHandle: [String: ShopifyProductDetail] = [:]

    // MARK: - Init

    init(repository: ShopifyProductRepository = ShopifyProductServiceDispatch()) {
        self.repository = repository
    }

    // MARK: - Computed

    var filteredProducts: [ShopifyProductDetail] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return products }

        return products.filter { product in
            product.title.localizedCaseInsensitiveContains(query)
                || product.vendor.localizedCaseInsensitiveContains(query)
                || product.productType.localizedCaseInsensitiveContains(query)
                || product.tags.contains { $0.localizedCaseInsensitiveContains(query) }
        }
    }

    var isLoading: Bool {
        if case .loading = loadState { return true }
        return false
    }

    var cartBadgeCount: Int {
        cartItems.reduce(0) { $0 + $1.quantity }
    }

    var cartSubtotal: Decimal {
        cartItems.reduce(Decimal(0)) { $0 + $1.lineTotal }
    }

    var formattedCartSubtotal: String {
        Self.currencyFormatter.string(from: cartSubtotal as NSDecimalNumber)
            ?? "$\(cartSubtotal)"
    }

    var isCartEmpty: Bool { cartItems.isEmpty }

    // MARK: - Product Actions

    func loadProducts() async {
        guard case .idle = loadState else { return }
        loadState = .loading

        do {
            let data = try await repository.fetchProducts()
            products = data.products
            productsByHandle = Dictionary(
                uniqueKeysWithValues: data.products.map { ($0.handle, $0) }
            )
            loadState = .loaded
        } catch {
            loadState = .error(error.localizedDescription)
        }
    }

    func refresh() async {
        loadState = .idle
        await loadProducts()
    }

    /// Resolves a handle for deep linking. Tries:
    /// 1. In-memory cache (instant)
    /// 2. Single-product fetch
    /// 3. Full catalog load (or waits for an in-flight load) → lookup
    func product(forHandle handle: String) async -> ShopifyProductDetail? {
        if let cached = productsByHandle[handle] {
            return cached
        }

        if let direct = try? await repository.fetchProduct(handle: handle) {
            productsByHandle[handle] = direct
            return direct
        }

        switch loadState {
        case .idle:
            await loadProducts()
        case .loading:
            await waitForCurrentLoadToFinish()
        case .loaded, .error:
            break
        }

        return productsByHandle[handle]
    }

    // MARK: - Cart Actions

    func addToCart(variant: ShopifyVariant, product: ShopifyProductDetail) {
        if let index = cartItems.firstIndex(where: { $0.variant.id == variant.id }) {
            cartItems[index].quantity += 1
        } else {
            cartItems.append(ShopifyCartItem(product: product, variant: variant, quantity: 1))
        }
    }

    func incrementQuantity(for item: ShopifyCartItem) {
        guard let index = cartItems.firstIndex(where: { $0.id == item.id }) else { return }
        cartItems[index].quantity += 1
    }

    func decrementQuantity(for item: ShopifyCartItem) {
        guard let index = cartItems.firstIndex(where: { $0.id == item.id }) else { return }
        if cartItems[index].quantity > 1 {
            cartItems[index].quantity -= 1
        } else {
            cartItems.remove(at: index)
        }
    }

    func removeItems(at offsets: IndexSet) {
        cartItems.remove(atOffsets: offsets)
    }

    func clearCart() {
        cartItems.removeAll()
    }

    // MARK: - Formatter

    private static let currencyFormatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = "CAD"
        f.currencySymbol = "$"
        return f
    }()

    /// Deep-link resolution can race with `HomeView.task { loadProducts() }`.
    /// If the catalog is already loading, wait briefly for that load to finish
    /// instead of returning `nil` immediately.
    private func waitForCurrentLoadToFinish() async {
        let maxPolls = 100 // ~5s at 50ms

        for _ in 0..<maxPolls {
            guard case .loading = loadState else { return }
            try? await Task.sleep(nanoseconds: 50_000_000)
        }
    }
}
