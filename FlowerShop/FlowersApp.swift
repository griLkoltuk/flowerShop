//
//  AppetizersApp.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI

@main
struct FlowersApp: App {
    
    @StateObject private var order = Order()
    
    var body: some Scene {
        WindowGroup {
            FlowerTabView().environmentObject(order) // all the child views of the flowerTabView will have access to the Order() object
        }
    }
}
