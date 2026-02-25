//
//  ShopifyNavi.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//
import SwiftUI

enum ShopifyNavigationRouter: ShopifyRouter {
    case home
    case enterDetails
    case cart
    
    // MARK: - Properties
    var id: Self {
        return self
    }
    
    // MARK: -
    
    func hash(into hasher: inout Hasher) {
        switch self {
        case .home:
            hasher.combine(0)
        case .enterDetails:
            hasher.combine(1)
        case .cart:
            hasher.combine(2)
        }
    }
    
    // MARK: - View
    
    @ViewBuilder
    func resolveViewForRouter() -> some View {
        switch self {
        case .home:
            HomeView()
        case .enterDetails:
            DetailsView()
        case .cart:
            CartView()
        }
    }
}

extension ShopifyNavigationRouter: Equatable {
    static func == (lhs: ShopifyNavigationRouter, rhs: ShopifyNavigationRouter) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
}
