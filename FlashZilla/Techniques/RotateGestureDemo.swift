//
//  RotateGestureDemo.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 16/05/2026.
//

import SwiftUI

struct RotateGestureDemo: View {
    @State private var rotationAmount = Angle.zero
    
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(.blue.gradient)
            .frame(width: 200, height: 200)
            .rotationEffect(rotationAmount)
            .animation(.bouncy, value: rotationAmount)
            .gesture(
                RotateGesture()
                    .onChanged { rotation in
                        rotationAmount = rotation.rotation
                    }
                    .onEnded { _ in
                        rotationAmount = .zero
                    }
            )
    }
}

#Preview {
    RotateGestureDemo()
}
