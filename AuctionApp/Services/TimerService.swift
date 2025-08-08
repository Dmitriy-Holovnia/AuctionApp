//
//  TimerService.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import Foundation

protocol TimerServiceProtocol {
    func start(duration: Int) -> AsyncStream<Int>
    func stop()
}

final class TimerService: TimerServiceProtocol {
    private var task: Task<Void, Never>?
    private var continuation: AsyncStream<Int>.Continuation?

    func start(duration: Int) -> AsyncStream<Int> {
        let stream = AsyncStream<Int> { continuation in
            self.continuation = continuation
            task = Task {
                for remaining in (0...duration).reversed() {
                    guard !Task.isCancelled else { break }
                    continuation.yield(remaining)
                    try? await Task.sleep(for: .seconds(1))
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
