//
//  FlowerListViewModel.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI
import Combine

final class FlowerListViewModel: ObservableObject {
    
    @Published var flowers: [Flower] = []
    @Published var alertItem: AlertItem?
    
    //Network call here
    func getFlowers(){
        NetworkManager.shared.getFlowers { [self] result in
            DispatchQueue.main.async{
                switch result {
                case .success(let flowers):
                    self.flowers = flowers
                    
                case .failure(let error):
                    switch error {
                    case .invalidData:
                        alertItem = AlertContext.invalidData
    
                    case .invalidURL:
                        alertItem = AlertContext.invalidURL
                        
                    case .invalidResponse:
                        alertItem = AlertContext.invalidResponse
                        
                    case .unableToComplete:
                        alertItem = AlertContext.unableToComplete
                        
                    }
                }
            }
        }
    }
}
