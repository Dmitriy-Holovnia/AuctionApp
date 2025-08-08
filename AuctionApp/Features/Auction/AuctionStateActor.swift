//
//  AuctionStateActor.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import Foundation

actor AuctionStateActor {
    private(set) var currentBid: Int = 0
    private(set) var currentWinner: String? = nil
    private(set) var isAuctionActive: Bool = false

    func startAuction() {
        currentBid = 0
        currentWinner = nil
        isAuctionActive = true
    }

    func stopAuction() {
        isAuctionActive = false
    }

    func tryPlaceBid(name: String, amount: Int) -> Bool {
        guard isAuctionActive,
              amount > currentBid else {
            return false
        }
        currentBid = amount
        currentWinner = name
        return true
    }

    func getSnapshot() -> (currentBid: Int, currentWinner: String?, isAuctionActive: Bool) {
        (currentBid, currentWinner, isAuctionActive)
    }
}
