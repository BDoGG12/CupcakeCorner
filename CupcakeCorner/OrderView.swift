//
//  OrderView.swift
//  CupcakeCorner
//
//  Created by Ben Do on 12/23/25.
//

import SwiftUI

struct OrderView: View {
    @State private var order = Order()
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Select your cake type", selection: $order.type) {
                        ForEach(Order.types.indices, id: \.self) {
                            Text(Order.types[$0])
                        }
                    }
                    
                    Stepper("Number of cakes: \(order.quantity)", value: $order.quantity, in: 3...20)
                }
                
                // Toggle Section for special request, extra frosting, and sprinkles
                Section {
                    Toggle("Any Special Requests?", isOn: $order.specialRequestEnabled)
                    
                    if order.specialRequestEnabled {
                        Toggle("Add Extra Frosting", isOn: $order.extraFrosting)
                        Toggle("Add Extra Sprinkles", isOn: $order.addSprinkles)
                    }
                }
                
                // Navigation Section
                Section {
                    NavigationLink("Delivery Details") {
                        AddressView(order: order)
                    }
                }
                .navigationTitle("Cupcake Corner")
            }
        }
    }
}

#Preview {
    OrderView()
}
