//
//  Order.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 7.10.2025.
//

import SwiftUI
import Combine

final class Order: ObservableObject {
    
    @Published var items: [Flower] = [] //array of Flowers
    
    var totalPrice: Double {
        items.reduce(0) { $0 + $1.price }
    }
    
    
    func add(_ flower: Flower) {
        items.append(flower)
    }
    
    
    func deleteItems(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

}
