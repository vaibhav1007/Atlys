//
//  PageControl.swift
//  Atlys
//
//  Created by Vaibhav Gupta on 02/10/25.
//

import SwiftUI

struct PageControl: View {
    let numberOfPages: Int
    let currentPage: Int
    
    private let dotSize: CGFloat = 8
    private let dotSpacing: CGFloat = 8
    
    var body: some View {
        HStack(spacing: dotSpacing) {
            ForEach(0..<numberOfPages, id: \.self) { index in
                Circle()
                    .fill(index == currentPage ? Color.primary : Color.primary.opacity(0.3))
                    .frame(width: dotSize, height: dotSize)
                    .animation(.easeInOut(duration: 0.2), value: currentPage)
            }
        }
        .padding(.vertical, 8)
    }
}
