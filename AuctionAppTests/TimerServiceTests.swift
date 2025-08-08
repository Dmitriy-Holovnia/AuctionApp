//
//  TimerServiceTests.swift
//  AuctionAppTests
//
//  Created by Dmitriy Holovnia on 08.08.2025.
//

import Testing
@testable import AuctionApp

struct TimerServiceTests {
    
    @Test func testTimerTicksCorrectly() async throws {
        let timerService = TimerService()
        let duration = 3
        var results: [Int] = []
        let stream = timerService.start(duration: duration)
        for await value in stream {
            results.append(value)
            if value == 0 { break }
        }
        let expectedResult = Array(stride(from: duration, through: 1, by: -1))
        #expect(results == expectedResult)
    }

    @Test func testTimerStopsEarly() async throws {
        let timerService = TimerService()
        var results: [Int] = []
        let duration = 5
        let stream = timerService.start(duration: duration)
        var count = 0
        for await value in stream {
            results.append(value)
            count += 1
            if count == 2 {
                timerService.stop()
            }
        }
        #expect(results.count < duration + 1)
    }
}
