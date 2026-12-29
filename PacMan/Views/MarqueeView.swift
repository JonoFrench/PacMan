//
//  MarqueeView.swift
//  PacMan
//
//  Created by Jonathan French on 28.12.26.
//

import Foundation
import SwiftUI


struct MarqueeView: View {
    @Environment(\.layoutMetrics) private var metrics
    let text: String
    var speed: CGFloat = 100 // Points per second
    var onFinished: (() -> Void)?
    @State private var offset: CGFloat = 0
    @State private var textWidth: CGFloat = 0

    init(text: String, speed: CGFloat = 160, onFinished: (() -> Void)? = nil) {
        self.text = text
        self.speed = speed
        self.onFinished = onFinished
    }
    
    var body: some View {
        GeometryReader { geometry in
            Text(text)
                .font(.custom("Emulogic", size: metrics.isPad ? 24 : 12))                .foregroundStyle(.white)
                .fixedSize()
                .background {
                    GeometryReader { textGeometry in
                        Color.clear
                            .onAppear {
                                textWidth = textGeometry.size.width
                                startScrollingContine(width: geometry.size.width)
                            }
                        }
                }
                .offset(x: offset)
        }
        .frame(height: 30)
        .clipped()
    }

    private func startScrolling(width: CGFloat) {
        guard textWidth > 0 else { return }

        offset = width

        let distance = width + textWidth
        let duration = Double(distance / speed)

        withAnimation(.linear(duration: duration), completionCriteria: .removed) {
            offset = -textWidth
        } completion: {
            onFinished?()
        }
    }
    
    private func startScrollingContine(width: CGFloat) {
        guard textWidth > 0 else { return }

        offset = width

        let distance = width + textWidth
        let duration = Double(distance / speed)

        withAnimation(
            .linear(duration: duration)
                .repeatForever(autoreverses: false)
        ) {
            offset = -textWidth
        }
    }
}

