//
//  Order.swift
//  RestaurantOrder
//
//  Created by Aleksandr Zhazhoyan on 09.08.2025.
//

import Foundation

enum OrderStatus: String {
    case queued = "В очереди"
    case cooking = "Готовится"
    case delivered = "Доставлен"
    case delivering = "Доставляется"
}

struct Order: Identifiable {
    let id = UUID()
    let name: String
    var status: OrderStatus = .queued
}
