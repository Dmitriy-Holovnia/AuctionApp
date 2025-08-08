//
//  BiddingService.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import Foundation

protocol BiddingServiceProtocol {
    func start() -> AsyncStream<(String, Int)>
    func stop()
}

final class BiddingService: BiddingServiceProtocol {
    private var task: Task<Void, Never>?
    private var continuation: AsyncStream<(String, Int)>.Continuation?

    func start() -> AsyncStream<(String, Int)> {
        let stream = AsyncStream<(String, Int)> { continuation in
            self.continuation = continuation
            task = Task {
                let names = ["Alice", "Bob", "Charlie", "Daisy", "Alex", "Dmitriy"]
                while !Task.isCancelled {
                    try? await Task.sleep(for: .seconds(Double.random(in: 1.0...2.0)))
                    let name = names.randomElement() ?? "Unknown"
                    let bid = Int.random(in: 101...999)
                    continuation.yield((name, bid))
                }
                continuation.finish()
            }
        }
        return stream
    }

    func stop() {
        task?.cancel()
        task = nil
        continuation?.finish()
        continuation = nil
    }
}
