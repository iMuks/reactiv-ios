//
//  HomeView.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import SwiftUI

struct HomeView: View {
    
    @Environment(ShopifyNavigationCoordinator.self) private var coordinator
    @Environment(ShopifyProductViewModel.self) private var viewModel
    @Environment(ShopifyClipRouteStore.self) private var routeStore

    
    private let columns = [
        GridItem(.adaptive(minimum: 160), spacing: 16)
    ]
    
    var body: some View {
        Group {
            switch viewModel.loadState {
            case .idle, .loading:
                loadingView
            case .loaded:
                catalogContent
            case .error(let message):
                errorView(message: message)
            }
        }
        .navigationTitle("Home")
        .navigationBarTitleDisplayMode(.large)
        .searchable(text: Bindable(viewModel).searchText, prompt: "Search products")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                cartButton
            }
        }
        .task {
            await viewModel.loadProducts()
        }
    }
    
    // MARK: - Catalog Grid

    private var catalogContent: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(viewModel.filteredProducts) { product in
                    Button {
                        routeStore.selectedProduct = product
                        coordinator.push(ShopifyNavigationRouter.enterDetails)
                    } label: {
                        ProductCard(product: product)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
            .padding(.top, 8)
        }
        .refreshable {
            await viewModel.refresh()
        }
        .overlay {
            if viewModel.filteredProducts.isEmpty && !viewModel.searchText.isEmpty {
                ContentUnavailableView.search(text: viewModel.searchText)
            }
        }
    }
    
    // MARK: - Loading

    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.2)
            Text("Loading products…")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Error

    private func errorView(message: String) -> some View {
        ContentUnavailableView {
            Label("Unable to Load Products", systemImage: "wifi.exclamationmark")
        } description: {
            Text(message)
        } actions: {
            Button("Try Again") {
                Task { await viewModel.refresh() }
            }
            .buttonStyle(.borderedProminent)
        }
    }
    
    // MARK: - Cart Button

    private var cartButton: some View {
        Button {
            coordinator.push(ShopifyNavigationRouter.cart)
        } label: {
            ZStack(alignment: .topTrailing) {
                Image(systemName: "cart")
                    .font(.body)
                CartBadge(count: viewModel.cartBadgeCount)
            }
        }
        .accessibilityLabel("Cart, \(viewModel.cartBadgeCount) items")
    }
}
