//
//  ReadingAccessibility.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 18/05/2026.
//

import SwiftUI

struct ReadingAccessibility: View {
    @Environment(\.accessibilityDifferentiateWithoutColor) var differentiateWithoutColor
    @Environment(\.accessibilityReduceMotion) var reduceMotion
    @Environment(\.accessibilityReduceTransparency) var reduceTransparency

    @State private var scaleAmount = 1.0

    var body: some View {
        VStack(spacing: 30) {
            HStack {
                if differentiateWithoutColor {
                    Image(systemName: "checkmark.circle")
                }

                Text("Success")
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(differentiateWithoutColor ? .black : .green, in: Capsule())
            .foregroundStyle(.white)

            HStack {
                if differentiateWithoutColor {
                    Image(systemName: "hand.point.up.left")
                }

                Button("Tap Me") {
                    /*
                    if reduceMotion {
                        updateScaleAmount()
                    } else {
                        withAnimation(.bouncy(extraBounce: 0.3)) {
                            updateScaleAmount()
                        }
                    }
                     */
                    
                    // After implementing withOptionalAnimation
                    withOptionalAnimation(.bouncy(extraBounce: 0.3)) {
                        updateScaleAmount()
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(differentiateWithoutColor ? .black : .green, in: Capsule())
            .foregroundStyle(.white)
            .scaleEffect(scaleAmount)
            
            ZStack {
                Circle()
                    .fill(.red)
                    .frame(width: 40, height: 40)
                    .offset(y: 50)

                Text("Hello, World!")
                    .padding(40)
                    .background(reduceTransparency ? .black : .black.opacity(0.1))
                    .foregroundStyle(reduceTransparency ? .white : .secondary)
                    .clipShape(.rect(cornerRadius: 12))
            }
        }
    }

    func updateScaleAmount() {
        if scaleAmount == 1.0 {
            scaleAmount = 1.5
        } else {
            scaleAmount = 1.0
        }
    }
    
    func withOptionalAnimation<Result>(_ animation: Animation? = .default, _ body: () throws -> Result) rethrows -> Result {
        if UIAccessibility.isReduceMotionEnabled {
            return try body()
        } else {
            return try withAnimation(animation, body)
        }
    }
}

#Preview {
    ReadingAccessibility()
}
