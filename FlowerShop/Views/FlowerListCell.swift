//
//  FlowerListCell.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI

struct FlowerListCell: View {
    
    var flower: Flower
    
    var body: some View {
        HStack{
            Image(flower.photo)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width:120, height:90)
                .clipShape(.capsule)
            
            VStack(alignment: .leading, spacing: 5){
                Text(flower.name)
                    .font(.title2)
                    .fontWeight(.medium)
                
                Text("₺\(flower.price, specifier: "%.2f")")
                    .foregroundStyle(Color.secondary)
                    .fontWeight(.semibold)
                }
            .padding(.leading)
            }
    }
}

#Preview {
    FlowerListCell(flower: MockData.sampleFlower)
}
