//
//  AuctionView.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import SwiftUI

struct AuctionView: View {
    
    @Bindable private var viewModel: AuctionViewModel
    
    init(viewModel: AuctionViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        VStack(spacing: 20) {
            title
            auctionInfo
            timerAndButtons
        }
        .padding(.horizontal, 20)
        .padding()
        .alert(model: $viewModel.alert)
    }
    
    private var title: some View {
        Text("Auction")
            .font(.largeTitle)
    }
    
    private var auctionInfo: some View {
        VStack(spacing: 20) {
            TextField("Your name", text: $viewModel.userName)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .autocorrectionDisabled(true)
                .padding(.horizontal)
                .disabled(viewModel.isAuctionActive)
            
            let name = viewModel.currentWinner ?? "None"
            Text(viewModel.isAuctionActive ? "Current leader: \(name)" : "Winner: \(name)")
                .font(.headline)
            
            Text("Current Price: $\(viewModel.currentBid)")
                .monospacedDigit()
                .font(.headline)
            
            TextField("Your bid", text: $viewModel.bidAmount)
                .keyboardType(.numberPad)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.numberPad)
                .padding(.horizontal)
        }
    }
    
    private var timerAndButtons: some View {
        VStack(spacing: 20) {
            Button("Place Bid") {
                viewModel.placeUserBid()
            }
            .disabled(!viewModel.isAuctionActive)
            
            HStack {
                Text("Time Remaining:")
                Text(String(format: "%3ds", viewModel.timeRemaining))
                    .font(.headline.monospacedDigit())
                    .frame(width: 50, alignment: .leading)
            }
            
            Button("Start New Auction") {
                viewModel.startAuction()
            }
            .disabled(viewModel.isAuctionActive)
            .padding(.top, 20)
        }
    }
}
