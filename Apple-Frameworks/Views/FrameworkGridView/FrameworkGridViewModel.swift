//
//  FrameworkGridViewModel.swift
//  Apple-Frameworks
//
//  Created by Jordan Austin on 12/31/25.
//

import SwiftUI
internal import Combine

final class FrameworkGridViewModel: ObservableObject {
    
    /* For older version of SwiftUI
    var selectedFramework: Framework? {
        didSet {
            isShowingDetailView = true
        }
    }
    
    
    @Published var isShowingDetailView = false
     */
    
    let columns: [GridItem] = [GridItem(.flexible()),
                               GridItem(.flexible()),
                               GridItem(.flexible())]
}
