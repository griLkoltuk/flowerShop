//
//  NetworkManager.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import Foundation

final class NetworkManager {
    //to access to singleton
    static let shared = NetworkManager()
    
    static let baseURL = "https://gist.githubusercontent.com/sandeepcmsm/2e1f5762fa5ca351d8f129e73c730071/raw/30fb98f124445596a2a96f60a233ab13d07167d0/"
    private let flowerURL = baseURL + "flowers.json"
    
    private init() {}
    // @escaping(Result<Success case, Error case>)
    func getFlowers(completed: @escaping(Result<[Flower], FLError>) -> Void){
        guard let url = URL(string: flowerURL) else {
            completed(.failure(.invalidURL))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { (data, response, error) in
            //if error has a value then failure
            if let _ = error{
                completed(.failure(.unableToComplete))
                return
            }
            
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                completed(.failure(.invalidResponse))
                return
            }
            
            guard let data = data else {
                completed(.failure(.invalidData))
                return
            }
            
            do {
                let decoder = JSONDecoder()
                let decodedResponse = try decoder.decode(FlowerResponse.self, from: data)
                completed(.success(decodedResponse.flowerlist))
            } catch {
                completed(.failure(.invalidData))
            }
        }
        
        task.resume()
    }
}
