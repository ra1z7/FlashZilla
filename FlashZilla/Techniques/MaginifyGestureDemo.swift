//
//  MaginifyGestureDemo.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 16/05/2026.
//

import SwiftUI

struct MaginifyGestureDemo: View {
    @State private var scaleAmount = 1.0
    
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(.blue.gradient)
            .frame(width: 200, height: 200)
            .scaleEffect(scaleAmount)
            .animation(.bouncy, value: scaleAmount)
            .gesture(
                MagnifyGesture()
                    .onChanged { value in
                        scaleAmount = value.magnification
                    }
                    .onEnded { _ in
                        scaleAmount = 1
                    }
            )
    }
}

#Preview {
    MaginifyGestureDemo()
}
