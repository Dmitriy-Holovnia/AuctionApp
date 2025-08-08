//
//  BiddingServiceTests.swift
//  AuctionAppTests
//
//  Created by Dmitriy Holovnia on 08.08.2025.
//

import Testing
@testable import AuctionApp

struct BiddingServiceTests {
    @Test func testBiddingServiceGeneratesBids() async throws {
        let service = BiddingService()
        let stream = service.start()
        var bids: [(String, Int)] = []
        var iterator = stream.makeAsyncIterator()
        for _ in 0..<3 {
            if let next = await iterator.next() {
                try #require(next != nil)
                bids.append(next)
            }
        }
        #expect(bids.count == 3)
        for (name, bid) in bids {
            #expect(!name.isEmpty)
            #expect((101...999).contains(bid))
        }
        service.stop()
    }

    @Test func testBiddingServiceStops() async throws {
        let service = BiddingService()
        let stream = service.start()
        var iterator = stream.makeAsyncIterator()
        service.stop()
        let next = await iterator.next()
        #expect(next == nil)
    }
}
