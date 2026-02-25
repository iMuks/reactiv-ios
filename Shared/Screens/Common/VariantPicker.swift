//
//  VariantPicker.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import SwiftUI

struct VariantPicker: View {
    let product: ShopifyProductDetail
    @Binding var selectedVariant: ShopifyVariant?

    var body: some View {
        if product.optionNames.count <= 1 {
            singleDimensionPicker
        } else {
            multiDimensionPicker
        }
    }

    // MARK: - Single Dimension

    private var singleDimensionPicker: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let name = product.optionNames.first {
                Text(name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(product.variants, id: \.id) { variant in
                        VariantChip(
                            label: variant.optionSummary.isEmpty ? variant.title : variant.optionSummary,
                            isSelected: selectedVariant?.id == variant.id,
                            isAvailable: variant.isAvailable
                        ) {
                            withAnimation(.easeInOut(duration: 0.15)) {
                                selectedVariant = variant
                            }
                        }
                    }
                }
            }
        }
    }

    // MARK: - Multi Dimension

    private var multiDimensionPicker: some View {
        MultiOptionPicker(product: product, selectedVariant: $selectedVariant)
    }
}

// MARK: - Multi Option Picker

private struct MultiOptionPicker: View {
    let product: ShopifyProductDetail
    @Binding var selectedVariant: ShopifyVariant?
    @State private var selections: [Int: String] = [:]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ForEach(Array(product.optionNames.enumerated()), id: \.offset) { index, name in
                VStack(alignment: .leading, spacing: 8) {
                    Text(name)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(product.optionValues(at: index + 1), id: \.self) { value in
                                VariantChip(
                                    label: value,
                                    isSelected: selections[index + 1] == value,
                                    isAvailable: true
                                ) {
                                    selections[index + 1] = value
                                    resolveVariant()
                                }
                            }
                        }
                    }
                }
            }
        }
        .onAppear { initializeSelections() }
    }

    private func initializeSelections() {
        guard let first = selectedVariant
                ?? product.variants.first(where: { $0.isAvailable })
                ?? product.variants.first else { return }
        if let o1 = first.option1 { selections[1] = o1 }
        if let o2 = first.option2 { selections[2] = o2 }
        if let o3 = first.option3 { selections[3] = o3 }
        selectedVariant = first
    }

    private func resolveVariant() {
        let match = product.variants.first { variant in
            (selections[1] == nil || variant.option1 == selections[1])
                && (selections[2] == nil || variant.option2 == selections[2])
                && (selections[3] == nil || variant.option3 == selections[3])
        }
        withAnimation(.easeInOut(duration: 0.15)) { selectedVariant = match }
    }
}

// MARK: - Variant Chip

private struct VariantChip: View {
    let label: String
    let isSelected: Bool
    let isAvailable: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isSelected ? Color.accentColor : Color(.systemGray6))
                )
                .foregroundStyle(isSelected ? .white : (isAvailable ? .primary : .secondary))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(
                            isSelected ? Color.accentColor : Color(.systemGray4),
                            lineWidth: isSelected ? 2 : 1
                        )
                )
        }
        .disabled(!isAvailable)
        .opacity(isAvailable ? 1.0 : 0.4)
    }
}
