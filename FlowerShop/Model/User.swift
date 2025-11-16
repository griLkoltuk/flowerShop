//
//  User.swift
//  FlowerShop
//
//  Created by Asli Nur Mahmutoglu on 7.10.2025.
//

import Foundation


struct User: Codable {
    
    var firstName   = ""
    var lastName    = ""
    var email       = ""
    var birthDate   = Date()
    var addCard     = false
    var anonymous   = false
    
}
