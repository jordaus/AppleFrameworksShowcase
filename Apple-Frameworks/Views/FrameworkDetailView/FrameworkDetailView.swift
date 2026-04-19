//
//  DetailView.swift
//  Apple-Frameworks
//
//  Created by Jordan Austin on 12/31/25.
//

import SwiftUI

struct FrameworkDetailView: View {
    
//    var framework: Framework
//    //@Binding var isShowingDetailView: Bool
//    @State private var isShowingSafariView = false
    @ObservedObject var viewModel: FrameworkDetailViewModel
    
    var body: some View {
        
        VStack {
            
            XDismissButton(isShowingDetailView: $viewModel.isShowingDetailView.wrappedValue)
            //Spacer()
            FrameworkTitleView(framework: viewModel.framework)
            Text(viewModel.framework.description)
                .font(.body)
                .padding()
            Spacer()
            
            Link(destination: URL(string: viewModel.framework.urlString) ?? URL(string: "https://www.youtube.com")!) {
                AFButtonView(title: "Learn More")
            }
            
//            Button {
//                viewModel.isShowingSafariView = true
//            } label: {
//                AFButtonView(title: "Learn More")
//            }
                
        }
//        .fullScreenCover(isPresented: $viewModel.isShowingSafariView) {
//            SafariView(url: URL(string: viewModel.framework.urlString) ?? URL(string: "https://www.youtube.com")!)
//        }
    }
}

#Preview {
    FrameworkDetailView(viewModel: FrameworkDetailViewModel(framework: MockData.sampleFramework, isShowingDetailView: .constant(true)))
        .preferredColorScheme(.dark)
}
