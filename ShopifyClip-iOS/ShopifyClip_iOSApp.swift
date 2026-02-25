//
//  ShopifyClip_iOSApp.swift
//  ShopifyClip-iOS
//
//  Created by Mukesh  Sharma on 2026-02-21.
//

import SwiftUI

@main
struct ShopifyClip_iOSApp: App {
    @State private var routeStore = ShopifyClipRouteStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(routeStore)
                .onContinueUserActivity(
                    NSUserActivityTypeBrowsingWeb,
                    perform: handleUserActivity
                )
        }
    }
    
    // MARK: - URL Handling

        /// Handles the incoming `NSUserActivity` from App Clip invocation.
        ///
        /// The URL arrives via the `_XCAppClipURL` environment variable and is
        /// delivered as a browsing web activity. We parse it and store the route
        /// in shared app state so the UI can consume it reliably after launch.
        @MainActor
        private func handleUserActivity(_ userActivity: NSUserActivity) {
            guard let url = userActivity.webpageURL else { return }
            print("url: \(url)")
            routeStore.handleInvocationURL(url)
        }
}
