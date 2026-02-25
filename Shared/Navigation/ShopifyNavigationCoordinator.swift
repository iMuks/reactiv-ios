//
//  ShopifyNavigationCoordinator.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-24.
//

import SwiftUI

@Observable
final class ShopifyNavigationCoordinator {
    
    public init() { }
    
    public var path = NavigationPath()
    public var isPresented: Bool = false

    public var fullScreenPath = NavigationPath()
    public var isFullScreenPresented: Bool = false
    
    public func push(_ screen: ShopifyNavigationRouter) {
        if isFullScreenPresented {
            fullScreenPath.append(screen)
        } else {
            path.append(screen)
        }
    }
    
    public func pop() {
        if isFullScreenPresented {
            if !fullScreenPath.isEmpty {
                fullScreenPath.removeLast()
            }
        } else {
            if !path.isEmpty {
                path.removeLast()
            }
        }
    }
    
    public func popToRoot() {
        if isFullScreenPresented {
            fullScreenPath.removeLast(fullScreenPath.count)
        } else {
            path.removeLast(path.count)
        }
    }
    
    public func present() {
        path.removeLast(path.count)
        isPresented = true
    }
    
    public func dismiss() {
        isPresented = false
    }
    
    public func dismissTakeOverScreen() {
        isFullScreenPresented = false
    }
}
