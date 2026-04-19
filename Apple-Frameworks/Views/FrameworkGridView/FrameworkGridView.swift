//
//  FrameworkGridView.swift
//  Apple-Frameworks
//
//  Created by Jordan Austin on 12/31/25.
//

import SwiftUI

struct FrameworkGridView: View {
    
    @StateObject private var viewModel = FrameworkGridViewModel()
    
    var body: some View {
        //NavigationView for older versions
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: viewModel.columns) {
                    ForEach(MockData.frameworks) { framework in
                        NavigationLink(value: framework) {
                            FrameworkTitleView(framework: framework)
                        }
                        /* For Older Versions of SwiftUI
                         .onTapGesture {
                         viewModel.selectedFramework = framework
                         
                         }
                         */
                    }
                }
            }
            .navigationTitle("Apple Frameworks")
            /* For older Versions of SwiftUI
             .sheet(isPresented: $viewModel.isShowingDetailView) {
             FrameworkDetailView(framework: viewModel.selectedFramework ?? MockData.sampleFramework, isShowingDetailView: $viewModel.isShowingDetailView)
             } */
            .navigationDestination(for: Framework.self) { framework in
                FrameworkDetailView(viewModel: FrameworkDetailViewModel(framework: framework, isShowingDetailView: .constant(true)))
            }
            
        }
        
        
    }
    
}

#Preview {
    FrameworkGridView()
        .preferredColorScheme(.dark)
}
