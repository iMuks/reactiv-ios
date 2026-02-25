//
//  ShopifyNavigationStack.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import SwiftUI

struct ShopifyNavigationStack: ViewModifier {
    var path: Binding<NavigationPath>
    
    func body(content: Content) -> some View {
        NavigationStack(path: path) {
            content
        }
    }
    
}

public extension View {
    func navigationPath(_ path: Binding<NavigationPath>) -> some View {
        modifier(ShopifyNavigationStack(path: path))
    }
}
