//
//  AFButtonView.swift
//  Apple-Frameworks
//
//  Created by Jordan Austin on 12/31/25.
//

import SwiftUI

struct AFButtonView: View {
    var title: String
    var body: some View {
        Text(title)
            .frame(width: 300, height: 50)
            .font(.title2)
            .fontWeight(.semibold)
            .background(.red)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding()
    }
}

#Preview {
    AFButtonView(title: "Learn More")
}
