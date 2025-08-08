//
//  Resolver+Extension.swift
//  AuctionApp
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import Swinject

extension Resolver {
    func resolve<T>(_ type: T.Type) -> T {
        guard let dependency = resolve(type) else {
            fatalError("Failed to resolve dependency: \(type)")
        }
        return dependency
    }
    
    func resolve<T, Arg>(_ type: T.Type, argument: Arg) -> T {
        guard let dependency = resolve(type, argument: argument) else {
            fatalError("Failed to resolve dependency: \(type) with argument: \(argument)")
        }
        return dependency
    }
}
