//
//  RequestView.swift
//  CupcakeCorner
//
//  Created by Ben Do on 12/22/25.
//

import SwiftUI

struct RequestView: View {
    @State private var results = [Result]()
    var body: some View {
        List(results, id: \.trackId) { item in
            VStack(alignment: .leading) {
                Text(item.collectionName)
                    .font(.headline)
                Text(item.collectionName)
            }
        }
        .task {
            await loadData()
        }
    }
    
    func loadData() async {
        // create the url we want to read
        guard let url = URL(string: "https://itunes.apple.com/search?term=taylor+swift&entity=song") else {
            print("Invalid URL")
            return
        }
        
        // fetch data from that URL
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            // Convert data to a response in JSON format
            if let decodedResponse = try? JSONDecoder().decode(Response.self, from: data) {
                results = decodedResponse.results
            }
        } catch {
            print("Invalid data")
        }
    }
}

#Preview {
    RequestView()
}
