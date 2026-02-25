//
//  DomainRepresentable.swift
//  Reactiv-iOS
//
//  Created by Mukesh  Sharma on 2026-02-23.
//

protocol DomainRepresentable {
    associatedtype DomainType
    var toDomain: DomainType { get }
}
