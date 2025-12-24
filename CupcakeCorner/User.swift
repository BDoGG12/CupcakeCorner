//
//  User.swift
//  CupcakeCorner
//
//  Created by Ben Do on 12/23/25.
//

import Foundation

@Observable
class User: Codable {
    enum CodingKeys: String, CodingKey {
        case _name = "name"
    }
    
    var name = "Taylor"
}
