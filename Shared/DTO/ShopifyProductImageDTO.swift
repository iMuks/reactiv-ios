//
//  ShopifyProductImageDTO.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//
import Foundation

struct ShopifyProductImageDTO: Decodable {
    let id: Int64
    let src: String
    let width: Int?
    let height: Int?
    let alt: String?
}
