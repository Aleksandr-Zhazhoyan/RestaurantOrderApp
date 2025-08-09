//
//  OrderManager.swift
//  RestaurantOrder
//
//  Created by Aleksandr Zhazhoyan on 09.08.2025.
//

import Foundation

@MainActor
class OrderManager: ObservableObject {
    @Published var orders: [Order] = []
    
    private let chef = Chef()
    private let courier = Courier()
    
    func addOrder(name: String) {
        let newOrder = Order(name: name)
        orders.append(newOrder)
        processOrder(newOrder)
    }
    
    private func processOrder(_ order: Order) {
        Task {
            var cookedOrder = await chef.cook(order: order)
            updateOrder(cookedOrder)
            
            let deliveredOrder = await courier.deliver(order: cookedOrder)
            updateOrder(deliveredOrder)
        }
    }
    
    private func updateOrder(_ updateOrder: Order) {
        if let index = orders.firstIndex(where: { $0.id == updateOrder.id }) {
            orders[index] = updateOrder
        }
    }
}
