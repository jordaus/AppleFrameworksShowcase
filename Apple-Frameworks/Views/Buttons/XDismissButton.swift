//
//  XDismissButton.swift
//  Apple-Frameworks
//
//  Created by Jordan Austin on 1/1/26.
//

import SwiftUI

struct XDismissButton: View {
    @Binding var isShowingDetailView: Bool
    var body: some View {
        HStack {
            Spacer()
            Button {
                isShowingDetailView = false
            } label: {
                Image(systemName: "xmark")
                    .font(.title)
                    .foregroundColor(Color(.label))
                    .frame(width: 44, height: 44)
                    
            }
        }
        .padding()
    }
}

#Preview {
    XDismissButton(isShowingDetailView: .constant(true))
}
