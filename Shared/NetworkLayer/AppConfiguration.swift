//
//  AppConfiguration.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

import Foundation

/// Compile-time configuration resolved by Active Compilation Conditions.
///
/// Xcode setup (Build Settings → Active Compilation Conditions):
/// ```
/// Reactiv-iOS (Release):    PRODUCTION
/// Reactiv-iOS (Debug):      DEBUG STAGING
/// Reactiv-iOS-Staging:      STAGING
/// ```
///
/// All values are baked in at build time — no runtime switching,
/// no accidental production calls from a staging build.
enum AppConfiguration {

    // MARK: - Base URL

    static let baseURL: URL = {
        #if PRODUCTION
        return URL(string: "https://shop.reactivapp.com")!
        #elseif STAGING
        return URL(string: "https://shop.reactivapp.com")!
        #elseif DEBUG
        return URL(string: "https://shop.reactivapp.com")!
        #else
        return URL(string: "https://shop.reactivapp.com")!
        #endif
    }()

    // MARK: - Host Validation

    static let expectedHost: String = {
        #if PRODUCTION
        return "shop.reactivapp.com"
        #elseif STAGING
        return "shop.reactivapp.com"
        #elseif DEBUG
        return "shop.reactivapp.com"
        #else
        return "shop.reactivapp.com"
        #endif
    }()

    // MARK: - Logging

    static let isLoggingEnabled: Bool = {
        #if DEBUG || STAGING
        return true
        #else
        return false
        #endif
    }()
}
