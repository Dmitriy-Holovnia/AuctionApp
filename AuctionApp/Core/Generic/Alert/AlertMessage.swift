//
//  AlertMessage.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 08.08.2025.
//

import Foundation

struct AlertMessage {

    let title: String
    let message: String
    let actions: [AlertAction]
    var isShowing = false

    init(title: String, message: String, actions: [AlertAction] = [.ok]) {
        self.title = title
        self.message = message
        self.actions = actions
    }

    init() {
        title = ""
        message = ""
        actions = []
    }
}

extension AlertMessage {

    init(error: Error) {
        title = "Error"
        let message = error.localizedDescription
        self.message = message
        isShowing = !message.isEmpty
        actions = [.ok]
    }
}
