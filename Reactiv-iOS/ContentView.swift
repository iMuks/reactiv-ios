//
//  ContentView.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-21.
//

import SwiftUI

struct ContentView: View {
    
    @Environment(ShopifyClipRouteStore.self) private var routeStore
    @State private var coordinator = ShopifyNavigationCoordinator()
    @State private var viewModel = ShopifyProductViewModel()

    
    var body: some View {
        ShopifyNavigationRouter.home
            .resolveViewForRouter()
            .navigationDestination(for: ShopifyNavigationRouter.self) { route in
                route.resolveViewForRouter()
            }
            .navigationPath($coordinator.path)
            .environment(coordinator)
            .environment(viewModel)
            .sheet(isPresented: $coordinator.isPresented) {
                EmptyView()
                    .navigationDestination(for: ShopifyNavigationRouter.self) { route in
                        route.resolveViewForRouter()
                    }
                    .navigationPath($coordinator.fullScreenPath)
                    .environment(coordinator)
                    .environment(viewModel)
            }
            .tint(.primary)
            .onChange(of: routeStore.pendingDeepLink) { _, newLink in
                guard let deepLink = newLink else { return }
                handleDeepLink(deepLink)
            }
    }
    
    // MARK: - Deep Link Handling

    private func handleDeepLink(_ deepLink: ShopifyDeepLink) {
        coordinator.popToRoot()

        switch deepLink {
        case .catalog:
            routeStore.consumeDeepLink()

        case .product(let handle):
            Task {
                if let product = await viewModel.product(forHandle: handle) {
                    routeStore.selectedProduct = product
                    coordinator.push(ShopifyNavigationRouter.enterDetails)
                }
                routeStore.consumeDeepLink()
            }
        }
    }
}

#Preview {
    ContentView()
}
