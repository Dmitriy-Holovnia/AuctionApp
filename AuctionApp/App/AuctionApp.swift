//
//  AuctionAppApp.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import SwiftUI

@main
struct AuctionAppApp: App {
    private var coordinator: AppCoordinator
    
    init() {
        coordinator = AppCoordinator(resolver: DIContainer.shared.container)
    }
    
    var body: some Scene {
        WindowGroup {
            coordinator.rootView()
        }
    }
}
