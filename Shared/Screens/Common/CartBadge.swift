//
//  CartBadge.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import SwiftUI

struct CartBadge: View {
    let count: Int

    var body: some View {
        if count > 0 {
            Text("\(count)")
                .font(.caption2)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .padding(5)
                .background(Color.red)
                .clipShape(Circle())
                .offset(x: 4, y: -4)
        }
    }
}
