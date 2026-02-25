//
//  DetailsView.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import SwiftUI

struct DetailsView: View {

    @Environment(ShopifyClipRouteStore.self) private var routeStore
    @Environment(ShopifyProductViewModel.self) private var viewModel
    @Environment(ShopifyNavigationCoordinator.self) private var coordinator

    @State private var selectedVariant: ShopifyVariant?
    @State private var showAddedConfirmation = false
    @State private var currentImageIndex = 0

    private var product: ShopifyProductDetail? {
        routeStore.selectedProduct
    }

    var body: some View {
        Group {
            if let product {
                productContent(product)
            } else {
                ContentUnavailableView(
                    "Product Not Found",
                    systemImage: "bag",
                    description: Text("This product could not be loaded.")
                )
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                cartButton
            }
        }
    }

    // MARK: - Product Content

    @ViewBuilder
    private func productContent(_ product: ShopifyProductDetail) -> some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    imageGallery(product)

                    VStack(alignment: .leading, spacing: 16) {
                        productHeader(product)
                        Divider()
                        variantSelection(product)

                        if !product.bodyText.isEmpty {
                            Divider()
                            descriptionSection(product)
                        }
                    }
                    .padding(.horizontal)

                    // Bottom padding for the sticky add-to-cart bar
                    Spacer().frame(height: 100)
                }
            }

            addToCartBar(product)
        }
        .navigationTitle(product.title)
        .onAppear {
            if selectedVariant == nil {
                selectedVariant = product.variants.first(where: { $0.isAvailable })
                    ?? product.variants.first
            }
        }
    }

    // MARK: - Image Gallery

    private func imageGallery(_ product: ShopifyProductDetail) -> some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $currentImageIndex) {
                if product.images.isEmpty {
                    imagePlaceholder.tag(0)
                } else {
                    ForEach(Array(product.images.enumerated()), id: \.element.id) { index, image in
                        RemoteImage(url: image.url, aspectRatio: 1.0).tag(index)
                    }
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: UIScreen.main.bounds.width)

            if product.images.count > 1 {
                pageIndicator(count: product.images.count)
                    .padding(.bottom, 12)
            }
        }
    }

    private var imagePlaceholder: some View {
        ZStack {
            Color(.systemGray6)
            Image(systemName: "photo")
                .font(.largeTitle)
                .foregroundStyle(.secondary)
        }
    }

    private func pageIndicator(count: Int) -> some View {
        HStack(spacing: 6) {
            ForEach(0..<count, id: \.self) { index in
                Circle()
                    .fill(index == currentImageIndex ? Color.primary : Color.secondary.opacity(0.4))
                    .frame(width: 7, height: 7)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(.ultraThinMaterial, in: Capsule())
    }

    // MARK: - Header

    private func productHeader(_ product: ShopifyProductDetail) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(product.vendor)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(product.title)
                .font(.title2)
                .fontWeight(.bold)

            if let variant = selectedVariant {
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Text(variant.formattedPrice)
                        .font(.title3)
                        .fontWeight(.semibold)

                    if let compareAt = variant.formattedCompareAtPrice {
                        Text(compareAt)
                            .font(.subheadline)
                            .strikethrough()
                            .foregroundStyle(.secondary)
                    }
                }

                if !variant.isAvailable {
                    Label("Out of Stock", systemImage: "xmark.circle")
                        .font(.subheadline)
                        .foregroundStyle(.red)
                }
            } else {
                Text(product.priceRange)
                    .font(.title3)
                    .fontWeight(.semibold)
            }
        }
    }

    // MARK: - Variants

    @ViewBuilder
    private func variantSelection(_ product: ShopifyProductDetail) -> some View {
        if product.variants.count > 1 {
            VariantPicker(product: product, selectedVariant: $selectedVariant)
        } else if let only = product.variants.first {
            Group {
                if only.title != "Default Title" {
                    Text(only.title)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .onAppear { selectedVariant = only }
        }
    }

    // MARK: - Description

    private func descriptionSection(_ product: ShopifyProductDetail) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Description")
                .font(.headline)
            Text(product.bodyText)
                .font(.body)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: - Add to Cart Bar

    private func addToCartBar(_ product: ShopifyProductDetail) -> some View {
        VStack(spacing: 0) {
            Divider()
            HStack(spacing: 16) {
                if let variant = selectedVariant {
                    Text(variant.formattedPrice)
                        .font(.title3)
                        .fontWeight(.bold)
                }

                Button {
                    guard let variant = selectedVariant else { return }
                    viewModel.addToCart(variant: variant, product: product)

                    withAnimation(.easeInOut(duration: 0.2)) { showAddedConfirmation = true }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        withAnimation(.easeInOut(duration: 0.2)) { showAddedConfirmation = false }
                    }
                } label: {
                    HStack {
                        Image(systemName: showAddedConfirmation ? "checkmark" : "cart.badge.plus")
                        Text(showAddedConfirmation ? "Added!" : "Add to Cart")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.mini)
                .disabled(selectedVariant == nil || !(selectedVariant?.isAvailable ?? false))
            }
            .padding(.horizontal)
            .padding(.vertical, 12)
            .background(.ultraThinMaterial)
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
    }
}
