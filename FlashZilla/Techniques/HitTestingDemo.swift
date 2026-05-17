//
//  HitTestingDemo.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 17/05/2026.
//

import SwiftUI

struct HitTestingDemo: View {
    var body: some View {
        UsingContentShape()
    }
}

struct UsingAllowsHitTesting: View {
    // SwiftUI doesn't just use a view's frame to decide what's tappable — it uses the view's visual content too.
    var body: some View {
        ZStack {
            Rectangle()
                .fill(Color.blue)
                .frame(width: 300, height: 300)
                .onTapGesture {
                    print("Rectangle tapped!")
                }

            Circle()
                .fill(Color.red)
                .frame(width: 300, height: 300)
                .onTapGesture {
                    print("Circle tapped!")
                }
                // Even though both shapes share the same 300×300 frame, tapping the corners hits the rectangle — because those corners are outside the circle's visual boundary, even though they're inside its frame.

                .allowsHitTesting(false)  // This makes a view completely transparent to taps — touches pass straight through to whatever is behind it. The circle still renders visually — it just refuses to intercept any touches. Everything lands on the rectangle behind it.
        }
    }
}

struct UsingContentShape: View {
    var body: some View {
        /*
        ZStack {
            Rectangle()
                .fill(Color.blue)
                .frame(width: 300, height: 300)
                .onTapGesture {
                    print("Rectangle tapped!")
                }
        
            Circle()
                .fill(Color.red)
                .frame(width: 300, height: 300)
                .contentShape(.rect)  // ← now the full square frame is tappable
                .onTapGesture {
                    print("Circle tapped!")
                }
        }
        // contentShape() lets you manually define what shape is considered tappable, overriding SwiftUI's default behaviour.
        */

        // Spacers in stacks is where contentShape() earns its place because they are not tappable by default:
        VStack {
            Text("Hello")
            Spacer().frame(height: 100)
            Text("World")
        }
        .contentShape(.rect)  // Now entire stack area is tappable
        .onTapGesture {
            print("VStack tapped!")
        }
    }
}

#Preview {
    HitTestingDemo()
}
