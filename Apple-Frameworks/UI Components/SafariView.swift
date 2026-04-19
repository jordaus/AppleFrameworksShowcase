//
//  SafariView.swift
//  Apple-Frameworks
//
//  Created by Jordan Austin on 1/1/26.
//

import SwiftUI
import SafariServices

struct SafariView : UIViewControllerRepresentable {
    var url: URL
    
    func makeUIViewController(context: UIViewControllerRepresentableContext<SafariView>) -> SFSafariViewController {
        return SFSafariViewController(url: url)
    }
    
    func updateUIViewController(_ uiViewController: SFSafariViewController, context: UIViewControllerRepresentableContext<SafariView>) {
        // Update the view controller if needed
    }
}
