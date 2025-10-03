//
//  CarouselView.swift
//  Atlys
//
//  Created by Vaibhav Gupta on 02/10/25.
//

import SwiftUI

struct CarouselView: View {
    let images: [String]
    
    @State private var currentIndex: Int = 0
    @State private var dragOffset: CGFloat = 0
    
    private let itemSpacing: CGFloat = -40
    private let sideItemScale: CGFloat = 0.85
    private let centerItemScale: CGFloat = 1.0
    
    var body: some View {
        GeometryReader { geometry in
            let availableWidth = geometry.size.width
            let itemWidth = availableWidth * 0.7
            
            VStack(spacing: 16) {
                HStack {
                    Spacer()
                    ZStack {
                        ForEach(images.indices, id: \.self) { index in
                            CarouselItemView(
                                imageName: images[index],
                                size: itemWidth
                            )
                            .scaleEffect(scaleForItem(at: index))
                            .offset(x: offsetForItem(at: index, itemWidth: itemWidth, availableWidth: availableWidth))
                            .zIndex(zIndexForItem(at: index))
                            .opacity(opacityForItem(at: index))
                        }
                    }
                    .frame(width: itemWidth, height: itemWidth)
                    Spacer()
                }
                .frame(height: itemWidth)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            dragOffset = value.translation.width
                        }
                        .onEnded { value in
                            handleDragEnd(
                                translation: value.translation.width,
                                velocity: value.predictedEndTranslation.width - value.translation.width,
                                itemWidth: itemWidth
                            )
                        }
                )
                
                PageControl(
                    numberOfPages: images.count,
                    currentPage: currentIndex
                )
            }
        }
        .frame(height: 250)
    }
    
    // MARK: - Position Calculations
    
    private func offsetForItem(at index: Int, itemWidth: CGFloat, availableWidth: CGFloat) -> CGFloat {
        let baseOffset = CGFloat(index - currentIndex) * (itemWidth + itemSpacing)
        return baseOffset + dragOffset
    }
    
    private func scaleForItem(at index: Int) -> CGFloat {
        let distance = distanceFromCenter(for: index)
        
        if distance < 0.5 {
            // Interpolate between center and side scale
            let progress = distance * 2
            return centerItemScale - (centerItemScale - sideItemScale) * progress
        }
        
        return sideItemScale
    }
    
    private func zIndexForItem(at index: Int) -> Double {
        let distance = distanceFromCenter(for: index)
        return 100 - distance
    }
    
    private func opacityForItem(at index: Int) -> Double {
        let distance = abs(CGFloat(index - currentIndex) + (dragOffset / 300))
        
        if distance > 2.5 {
            return 0
        }
        
        return 1.0
    }
    
    private func distanceFromCenter(for index: Int) -> Double {
        abs(Double(index - currentIndex) + Double(dragOffset / 300))
    }
    
    // MARK: - Gesture Handling
    
    private func handleDragEnd(translation: CGFloat, velocity: CGFloat, itemWidth: CGFloat) {
        let threshold = itemWidth * 0.3
        let velocityThreshold: CGFloat = 300
        
        var newIndex = currentIndex
        
        // Determine swipe direction based on translation and velocity
        if translation < -threshold || velocity < -velocityThreshold {
            // Swipe left - go to next
            newIndex = min(currentIndex + 1, images.count - 1)
        } else if translation > threshold || velocity > velocityThreshold {
            // Swipe right - go to previous
            newIndex = max(currentIndex - 1, 0)
        }
        
        // Animate to new position
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            currentIndex = newIndex
            dragOffset = 0
        }
    }
}


#Preview {
    CarouselView(images: [
        "Thailand",
        "Paris",
        "NewYork",
        "Malysia",
        "Dubai"
    ])
}
