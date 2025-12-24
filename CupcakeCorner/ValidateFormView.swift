//
//  ValidateFormView.swift
//  CupcakeCorner
//
//  Created by Ben Do on 12/22/25.
//

import SwiftUI

struct ValidateFormView: View {
    @State private var username = ""
    @State private var email = ""
    var disabledForm: Bool {
        username.count < 5 || email.count < 5
    }
    
    var body: some View {
        Form {
            Section {
                TextField("Username", text: $username)
                TextField("Email", text: $email)
            }
            
            Section {
                Button("Create account") {
                    print("creating account")
                }
            }
            .disabled(disabledForm)
        }
    }
}

#Preview {
    ValidateFormView()
}
