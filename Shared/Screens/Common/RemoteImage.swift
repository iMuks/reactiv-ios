//
//  RemoteImage.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import SwiftUI

struct RemoteImage: View {
    let url: URL?
    var aspectRatio: CGFloat = 1.0

    var body: some View {
        AsyncImage(url: optimizedURL) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(aspectRatio, contentMode: .fill)
            case .failure:
                placeholder
            case .empty:
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            @unknown default:
                placeholder
            }
        }
    }

    private var optimizedURL: URL? {
        guard let url else { return nil }
        let str = url.absoluteString
        guard str.contains("cdn.shopify.com"), !str.contains("?") else { return url }
        return URL(string: "\(str)?width=600")
    }

    private var placeholder: some View {
        ZStack {
            Color(.systemGray6)
            Image(systemName: "photo")
                .font(.title2)
                .foregroundStyle(.tertiary)
        }
    }
}
