//
//  DependencyMap.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import Foundation
import Swinject

enum DependencyMap {
    static func registerDependencies(in container: Container) {
        container.register(TimerServiceProtocol.self) { _ in
            TimerService()
        }.inObjectScope(.container)
        container.register(BiddingServiceProtocol.self) { _ in
            BiddingService()
        }.inObjectScope(.container)
    }
}
