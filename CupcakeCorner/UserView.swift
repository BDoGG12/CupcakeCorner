//
//  UserView.swift
//  CupcakeCorner
//
//  Created by Ben Do on 12/23/25.
//

import SwiftUI

struct UserView: View {
    var body: some View {
        Button("Encode Taylor", action: encodeTaylor)
    }
    
    func encodeTaylor() {
        let data = try! JSONEncoder().encode(User())
        let str = String(decoding: data, as: UTF8.self)
        print(str)
    }
}

#Preview {
    UserView()
}
