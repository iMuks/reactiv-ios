//
//  CartView.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import SwiftUI

struct CartView: View {

    @Environment(ShopifyProductViewModel.self) private var viewModel
    @Environment(ShopifyNavigationCoordinator.self) private var coordinator

    var body: some View {
        Group {
            if viewModel.isCartEmpty {
                emptyState
            } else {
                cartContent
            }
        }
        .navigationTitle("Cart")
        .navigationBarTitleDisplayMode(.large)
    }

    // MARK: - Empty State

    private var emptyState: some View {
        ContentUnavailableView {
            Label("Cart is Empty", systemImage: "cart")
        } description: {
            Text("Browse products and add items to your cart.")
        } actions: {
            Button("Continue Shopping") {
                coordinator.popToRoot()
            }
            .buttonStyle(.borderedProminent)
        }
    }

    // MARK: - Cart Content

    private var cartContent: some View {
        VStack(spacing: 0) {
            List {
                ForEach(viewModel.cartItems) { item in
                    cartRow(item)
                }
                .onDelete { offsets in
                    viewModel.removeItems(at: offsets)
                }
            }
            .listStyle(.insetGrouped)

            checkoutBar
        }
    }

    // MARK: - Cart Row

    private func cartRow(_ item: ShopifyCartItem) -> some View {
        HStack(spacing: 12) {
            RemoteImage(url: item.product.primaryImageURL)
                .frame(width: 72, height: 72)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(item.product.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(2)

                if item.variant.title != "Default Title" {
                    Text(item.variant.optionSummary)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Text(item.formattedLineTotal)
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }

            Spacer()

            quantityStepper(for: item)
        }
        .padding(.vertical, 4)
    }

    // MARK: - Quantity Stepper

    private func quantityStepper(for item: ShopifyCartItem) -> some View {
        HStack(spacing: 12) {
            Button {
                viewModel.decrementQuantity(for: item)
            } label: {
                Image(systemName: item.quantity == 1 ? "trash" : "minus")
                    .font(.caption)
                    .frame(width: 28, height: 28)
                    .background(Color(.systemGray6))
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)

            Text("\(item.quantity)")
                .font(.subheadline)
                .fontWeight(.medium)
                .frame(minWidth: 20)

            Button {
                viewModel.incrementQuantity(for: item)
            } label: {
                Image(systemName: "plus")
                    .font(.caption)
                    .frame(width: 28, height: 28)
                    .background(Color(.systemGray6))
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - Checkout Bar

    private var checkoutBar: some View {
        VStack(spacing: 0) {
            Divider()
            VStack(spacing: 12) {
                HStack {
                    Text("Subtotal")
                        .font(.headline)
                    Spacer()
                    Text(viewModel.formattedCartSubtotal)
                        .font(.headline)
                }

                Button {
                    // Checkout action — placeholder
                } label: {
                    Text("Proceed to Checkout")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
            .padding()
            .background(.ultraThinMaterial)
        }
    }
}
