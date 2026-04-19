//
//  DetailView.swift
//  Apple-Frameworks
//
//  Created by Jordan Austin on 12/31/25.
//

import SwiftUI

struct FrameworkDetailView: View {
    
    var framework: Framework
    //@Binding var isShowingDetailView: Bool
    @State private var isShowingSafariView = false
    
    var body: some View {
        
        VStack {
            
            //XDismissButton(isShowingDetailView: $isShowingDetailView)
            //Spacer()
            FrameworkTitleView(framework: framework)
            Text(framework.description)
                .font(.body)
                .padding()
            Spacer()
            Button {
                isShowingSafariView = true
            } label: {
                AFButtonView(title: "Learn More")
            }
                
        }
        .fullScreenCover(isPresented: $isShowingSafariView) {
            SafariView(url: URL(string: framework.urlString) ?? URL(string: "https://www.youtube.com")!)
        }
    }
}

#Preview {
    FrameworkDetailView(framework: MockData.sampleFramework)
        .preferredColorScheme(.dark)
}
