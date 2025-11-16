//
//  Untitled.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import Foundation
//when we get json from the server with "Decodable" this will decode that into our appetizer object
struct Flower: Decodable, Identifiable {
    //name properties exactly like the json
    let productId: Int
    let name: String
    let photo: String
    let price: Double
    let instructions: String
    let category: String
    
    var id: Int { productId } // 👈 tells SwiftUI which property is the identifier
}

struct FlowerResponse: Decodable {
    let flowerlist: [Flower]
}


struct MockData {
    static let sampleFlower = Flower(      productId: 0,
                                           name: "Test Flower",
                                           photo:"camellia.jpg",
                                           price:9.99,
                                           instructions:"Yeah this flower is beautiful",
                                           category: "Roses from the world")
    static let sampleFlower1 = Flower(     productId: 1,
                                           name: "Test Flower",
                                           photo:"camellia.jpg",
                                           price:9.99,
                                           instructions:"Yeah this flower is beautiful",
                                           category: "Roses from the world")
    static let sampleFlower2 = Flower(     productId: 2,
                                           name: "Test Flower",
                                           photo:"camellia.jpg",
                                           price:9.99,
                                           instructions:"Yeah this flower is beautiful",
                                           category: "Roses from the world")
    static let sampleFlower3 = Flower(     productId: 3,
                                           name: "Test Flower",
                                           photo:"camellia.jpg",
                                           price:9.99,
                                           instructions:"Yeah this flower is beautiful",
                                           category: "Roses from the world")
    
    static let flowers = [sampleFlower1,sampleFlower2,sampleFlower3]
                                           
}
