//
//  Chef.swift
//  RestaurantOrder
//
//  Created by Aleksandr Zhazhoyan on 09.08.2025.
//

import Foundation

actor Chef {
    func cook(order: Order) async -> Order {
        var updatedOrder = order
        updatedOrder.status = .cooking
        try? await Task.sleep(nanoseconds: UInt64(Int.random(in: 3...7)) * 1_000_000_000)
        return updatedOrder
    }
}
