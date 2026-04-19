//
//  FrameworkDetailViewModel.swift
//  Apple-Frameworks
//
//  Created by Jordan Austin on 4/19/26.
//

import SwiftUI
internal import Combine

final class FrameworkDetailViewModel: ObservableObject {
    let framework: Framework
    var isShowingDetailView: Binding<Bool>
    @Published var isShowingSafariView = false
    
    init (framework: Framework, isShowingDetailView: Binding<Bool>) {
        self.framework = framework
        self.isShowingDetailView = isShowingDetailView
    }
}

