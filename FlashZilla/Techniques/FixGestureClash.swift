//
//  FixGestureClash.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 16/05/2026.
//

import SwiftUI

struct FixGestureClash: View {
    var body: some View {
        VStack {
            Text("Hello, World!")
                .onTapGesture {
                    print("Text tapped")
                }
        }
        // .onTapGesture {
        //     print("VStack tapped")
        // }
        // In this situation SwiftUI will always give the child’s gesture priority, which means when you tap the text view above you’ll see “Text tapped”.
        
        // However, if you want to change that you can use the highPriorityGesture() modifier to force the parent’s gesture to trigger instead, like this:
        // .highPriorityGesture(
        //     TapGesture()
        //         .onEnded {
        //             print("VStack tapped")
        //         }
        // )
        
        // Alternatively, you can use the simultaneousGesture() modifier to tell SwiftUI you want both the parent and child gestures to trigger at the same time, like this:
        .simultaneousGesture(
            TapGesture()
                .onEnded {
                    print("VStack also tapped")
                }
        )
    }
}

#Preview {
    FixGestureClash()
}
