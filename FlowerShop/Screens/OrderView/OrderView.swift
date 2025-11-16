//
//  OrderView.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI
import Combine

struct OrderView: View {
    
    @EnvironmentObject var order: Order
    
    var body: some View {
        NavigationView{
            ZStack{
            VStack{
                List{
                    ForEach(order.items) { flower in
                        FlowerListCell(flower: flower)}
                    .onDelete(perform: order.deleteItems)
                    }
                
                .listStyle(PlainListStyle())
                
                Button{
                    print("order placed")
                }
                label:{
                    Text("$\(order.totalPrice, specifier: "%.2f" )-Place Order")
                        .font(.default)
                        .foregroundStyle(Color.white)
                        .frame(width: 300, height: 50)
                        .background(Color.brand)
                        .clipShape(.buttonBorder)
                }.padding(20)
            }
            }
            .navigationTitle(Text("🧾Orders"))
        }
    }
}


#Preview {
    OrderView()
        .environmentObject(Order())
}
