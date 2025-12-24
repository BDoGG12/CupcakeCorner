//
//  RequestModel.swift
//  CupcakeCorner
//
//  Created by Ben Do on 12/22/25.
//

import Foundation

struct Response: Codable {
    var results: [Result]
}

struct Result: Codable {
    var trackId: Int
    var trackName: String
    var collectionName: String
}
