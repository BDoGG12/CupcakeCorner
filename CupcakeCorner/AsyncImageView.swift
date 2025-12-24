//
//  AsyncImageView.swift
//  CupcakeCorner
//
//  Created by Ben Do on 12/22/25.
//

import SwiftUI

struct AsyncImageView: View {
    var body: some View {
        AsyncImage(url: URL(string: "https://hws.dev/img/logo.png")) { phase in
            if let image = phase.image {
                image
                    .resizable()
                    .scaledToFit()
            } else if phase.error != nil {
                Text("Error loading image")
            } else {
                ProgressView()
            }
        }
        .frame(width: 200, height: 200)

    }
}

#Preview {
    AsyncImageView()
}
