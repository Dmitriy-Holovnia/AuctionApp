//
//  AuctionCoordinator.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import SwiftUI
import Swinject

final class AuctionCoordinator: Coordinator {
    private let resolver: Resolver
    private let viewModel: AuctionViewModel

    init(resolver: Resolver) {
        self.resolver = resolver
        self.viewModel = AuctionViewModel(
            timerService: resolver.resolve(TimerServiceProtocol.self),
            biddingService: resolver.resolve(BiddingServiceProtocol.self)
        )
    }

    func start() -> some View {
        AuctionView(viewModel: viewModel)
    }
}
