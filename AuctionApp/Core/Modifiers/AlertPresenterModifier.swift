//
//  AlertPresenterModifier.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 08.08.2025.
//

import SwiftUI

extension View {
    func alert(model: Binding<AlertMessage>) -> some View {
        return alert(
            model.wrappedValue.title,
            isPresented: model.isShowing,
            actions: {
                ForEach(model.wrappedValue.actions) { action in
                    Button(action.title, role: action.role, action: action.onTap)
                }
            },
            message: {
                Text(model.wrappedValue.message)
            }
        )
    }
}
