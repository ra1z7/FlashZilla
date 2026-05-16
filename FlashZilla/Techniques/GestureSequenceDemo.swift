//
//  GestureSequenceDemo.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 16/05/2026.
//

import SwiftUI

struct GestureSequenceDemo: View {
    @State private var isSelected = false
    @State private var offset = CGSize.zero
    
    var body: some View {
        let selectGesture = LongPressGesture()
            .onEnded { _ in
                isSelected = true
            }
        
        let dragGesture = DragGesture(minimumDistance: 0)  // DragGesture() has a default minimumDistance: 10, meaning it only recognizes (and fires onEnded) if the finger moves at least 10 points. Making it 0 means onEnded fires when user lifts finger without moving it
            .onChanged { dragValue in
                offset = dragValue.translation
            }
            .onEnded { _ in
                offset = .zero
                isSelected = false
            }
        
        Circle()
            .fill(Color.blue.gradient)
            .frame(width: 100, height: 100)
            .scaleEffect(isSelected ? 1.2 : 1)
            .offset(offset)
            .animation(.bouncy(extraBounce: 0.2), value: isSelected)
            .gesture(selectGesture.sequenced(before: dragGesture))
    }
}

#Preview {
    GestureSequenceDemo()
}
