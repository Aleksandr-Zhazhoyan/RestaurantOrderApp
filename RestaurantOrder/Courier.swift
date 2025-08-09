//
//  Courier.swift
//  RestaurantOrder
//
//  Created by Aleksandr Zhazhoyan on 09.08.2025.
//

import Foundation

actor Courier {
    func deliver(order: Order) async -> Order {
        var updatedOrder = order
        updatedOrder.status = .delivering
        try? await Task.sleep(nanoseconds: UInt64(Int.random(in: 2...5)) * 1_000_000_000)
        updatedOrder.status = .delivered
        return updatedOrder
    }
}
