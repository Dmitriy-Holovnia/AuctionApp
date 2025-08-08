//
//  AppCoordinator.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import SwiftUI
import Swinject

protocol Coordinator {
    associatedtype ViewType: View
    func start() -> ViewType
}


@Observable
final class AppCoordinator {
    
    private let resolver: Resolver

    init(resolver: Resolver) {
        self.resolver = resolver
    }

    func rootView() -> some View {
        AuctionCoordinator(resolver: resolver)
            .start()
            
    }
}
