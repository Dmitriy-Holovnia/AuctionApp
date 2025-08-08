//
//  AuctionViewModel.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import Combine
import Foundation

@Observable
final class AuctionViewModel {
    
    // MARK: - Public State

    var userName: String = ""
    var bidAmount: String = ""
    var currentWinner: String? = nil
    var currentBid: Int = 0
    var timeRemaining: Int = 0
    var isAuctionActive: Bool = false
    var alert: AlertMessage = AlertMessage()

    
    // MARK: - Private Properties

    private var task: Task<Void, Never>?

    private let timerService: TimerServiceProtocol
    private let biddingService: BiddingServiceProtocol
    private let state: AuctionStateActor

    
    // MARK: - Init

    init(timerService: TimerServiceProtocol, biddingService: BiddingServiceProtocol) {
        self.timerService = timerService
        self.biddingService = biddingService
        self.state = AuctionStateActor()
    }

    
    // MARK: - Public Methods

    func startAuction() {
        guard !userName.isEmpty else {
            showAlert(title: "Enter your name first")
            return
        }
        task?.cancel()
        task = nil
        task = Task { @MainActor in
            defer {
                task = nil
            }
            await state.startAuction()
            await updateUI()
            isAuctionActive = true
            let bidStream = biddingService.start()
            let timeStream = timerService.start(duration: 30)
            await withTaskGroup(of: Void.self) { group in
                group.addTask {
                    await self.startTimer(timeStream: timeStream)
                }
                group.addTask {
                    await self.startSimulation(bidStream: bidStream)
                }
            }
        }
    }

    func placeUserBid() {
        guard let bid = Int(bidAmount),
              !userName.isEmpty else {
            return
        }
        Task { @MainActor in
            let success = await state.tryPlaceBid(name: userName, amount: bid)
            if success {
                await updateUI()
                bidAmount = ""
            } else {
                await MainActor.run {
                    showAlert(title: "Your bid is lower than the current bid.")
                }
            }
        }
    }
}


// MARK: - Private Methods

private extension AuctionViewModel {
    func showAlert(title: String, message: String = "") {
        alert = .init(title: title, message: message)
        alert.isShowing = true
    }
    
    func updateUI() async {
        let snapshot = await state.getSnapshot()
        await MainActor.run {
            currentBid = snapshot.currentBid
            currentWinner = snapshot.currentWinner
        }
    }
    
    private func endAuction() async {
        await state.stopAuction()
        await MainActor.run {
            isAuctionActive = false
            if let currentWinner {
                showAlert(title: "Auction finished", message: "\(currentWinner) won!")
            } else {
                showAlert(title: "No winner")
            }
        }
        biddingService.stop()
        timerService.stop()
    }


    func startTimer(timeStream: AsyncStream<Int>) async {
        for await remaining in timeStream {
            await MainActor.run {
                timeRemaining = remaining
            }
            if remaining == 0 {
                await endAuction()
            }
        }
    }

    func startSimulation(bidStream: AsyncStream<(String, Int)>) async {
        for await (name, bid) in bidStream {
            let success = await state.tryPlaceBid(name: name, amount: bid)
            if success {
                await updateUI()
            }
        }
    }
}
