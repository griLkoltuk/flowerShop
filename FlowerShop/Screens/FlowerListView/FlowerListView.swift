//
//  ListView.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI

struct FlowerListView: View {
    
    @StateObject var viewModel = FlowerListViewModel()
    @State private var isShowingDetail = false
    @State private var selectedFlower : Flower?
    
    var body: some View {
        ZStack{
            NavigationView{
                List(viewModel.flowers, id:\.productId){ flower in
                    FlowerListCell(flower: flower)
                        .onTapGesture {
                            selectedFlower = flower
                            isShowingDetail = true
                        }
                }.navigationTitle(Text("🌹List"))
                    .disabled(isShowingDetail)
            }
            
            .onAppear{
                viewModel.getFlowers()
            }
            
            .blur(radius: isShowingDetail ? 10 : 0)
            
            if isShowingDetail{
                FlowerDetailView(flower: selectedFlower!, isShowingDetail: $isShowingDetail)
            }
        }//the end of Zstack
        
        .alert(item: $viewModel.alertItem){alertItem in
            Alert(title:alertItem.title,
                  message: alertItem.message,
                  dismissButton:alertItem.dismissButton)
        }
    }
    
}

#Preview {
    FlowerListView()
}
