//
//  FlowerTabView.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI

struct FlowerTabView: View {
    
    @EnvironmentObject var order: Order
    
    var body: some View {
        //TabView is for the tabs at the bottom of the screen, you click and you go to that View
        TabView{
            FlowerListView()
                .tabItem{
                    Image(systemName: "house")
                    Text("Home")
                }
            AccountView()
                .tabItem{
                    Image(systemName: "person")
                    Text("Account")
                }
            OrderView()
                .tabItem{
                    Image(systemName: "bag")
                    Text("Orders")
                }
        } .tint(Color.brand)
    }
}

#Preview {
    FlowerTabView()
        .environmentObject(Order())
}
