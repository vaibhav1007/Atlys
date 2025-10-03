//
//  CarouselItemView.swift
//  Atlys
//
//  Created by Vaibhav Gupta on 02/10/25.
//

import SwiftUI

struct CarouselItemView: View {
    let imageName: String
    let size: CGFloat
    
    var body: some View {
        Image(imageName)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: size, height: size)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(
                Text(imageName)
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)
            )
            .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}


#Preview {
    CarouselItemView(imageName: "Thailand", size: 250)
}
