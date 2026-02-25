//
//  ShopifyRouter.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-25.
//

import SwiftUI

protocol ShopifyRouter: Hashable {
    associatedtype V: View
    
    func resolveViewForRouter() -> V
}


