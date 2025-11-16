//
//  FlowerDetailView.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI

struct FlowerDetailView: View {
    
    @EnvironmentObject var order: Order
    
    let flower : Flower
    @Binding var isShowingDetail : Bool
    
    var body: some View {
        VStack {
            Image(flower.photo)
                .resizable()
                .padding(20)
                .frame(width: 300, height:225)
            
            VStack{
                Text(flower.name)
                    .font(.title2)
                    .fontWeight(.semibold)
                Text(flower.instructions)
                    .multilineTextAlignment(.center)
                    .font(.body)
                    .padding()
                
                HStack(spacing:30){
                    VStack(spacing:5){
                        Text("Category")
                            .bold()
                            .font(.caption)
                        
                        Text(flower.category)
                            .foregroundStyle(Color.secondary)
                            .fontWeight(.semibold)
                            .font(.caption)
                            .italic()
                    }
                    VStack(spacing:5){
                        Text("Price")
                            .bold()
                            .font(.caption)
                        
                        Text("₺\(flower.price, specifier: "%.2f")")
                            .foregroundStyle(Color.secondary)
                            .fontWeight(.semibold)
                            .font(.caption)
                            .italic()
                    }
                }
            }
            
            Spacer()
            
            Button{
                order.add(flower) // from the model Order
                isShowingDetail = false
            }
            label:{
                Text("₺\(flower.price, specifier: "%.2f") - Add to Order")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .frame(width: 260, height: 50)
                    .foregroundStyle(Color.white)
                    .background(Color.brand)
            }.clipShape(RoundedRectangle(cornerRadius: 10))
            .padding(30)
        }
        .frame(width: 320, height: 520)
        .background(Color(.systemBackground))
        .shadow(radius: 40)
        .overlay(Button{
            isShowingDetail = false
        }label:{
            //this zstack is styling for the X button
            ZStack{
                Circle()
                    .frame(width:30, height: 30)
                    .foregroundStyle(Color.white)
                    .opacity(0.6)
                
                Image(systemName: "xmark")
                    .frame(width:44, height: 44)
                    .foregroundStyle(Color.black)
            }
            }, alignment: .topTrailing)
    }
}

#Preview {
    FlowerDetailView(flower: MockData.sampleFlower, isShowingDetail: .constant(true)
    )
    .environmentObject(Order())
}
