//
//  Reactiv_iOSApp.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-21.
//

import SwiftUI

@main
struct Reactiv_iOSApp: App {
    @State private var routeStore = ShopifyClipRouteStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(routeStore)

        }
    }
}
