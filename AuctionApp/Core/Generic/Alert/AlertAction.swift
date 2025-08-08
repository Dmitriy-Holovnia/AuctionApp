//
//  AlertAction.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 08.08.2025.
//

import SwiftUI

struct AlertAction: Identifiable {
    
    var id = UUID().uuidString
    let title: String
    let role: ButtonRole?
    let onTap: () -> Void

    static var ok = AlertAction(title: "OK", role: .cancel, onTap: {})

    init(title: String, role: ButtonRole? = nil, onTap: @escaping () -> Void = {}) {
        self.title = title
        self.role = role
        self.onTap = onTap
    }
}
