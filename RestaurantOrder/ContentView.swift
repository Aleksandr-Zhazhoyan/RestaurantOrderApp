//
//  ContentView.swift
//  RestaurantOrder
//
//  Created by Aleksandr Zhazhoyan on 09.08.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var orderManager = OrderManager()
    @State private var orderCounter = 1
    
    var body: some View {
        NavigationStack{
            VStack {
                List(orderManager.orders) { order in
                    HStack {
                        Text(order.name)
                        
                        Spacer()
                        
                        Text(order.status.rawValue)
                            .foregroundStyle(.gray)
                            .italic()
                    }
                }
                
                Button("Добавить заказ") {
                    orderManager.addOrder(name: "Заказ : \(orderCounter)")
                    orderCounter += 1
                }
                .padding()
                .background(.blue)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .navigationTitle("Заказы")
        }
    }
}

#Preview {
    ContentView()
}
