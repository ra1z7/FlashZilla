//
//  OnTapGestureWithCount.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 16/05/2026.
//

import SwiftUI

struct OnTapGestureWithCount: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Single Tap")
                .onTapGesture {
                    print("Tapped Once!")
                }
            
            Text("Double Tap")
                .onTapGesture(count: 2) {
                    print("Tapped Twice!")
                }
            
            Text("Triple Tap")
                .onTapGesture(count: 3) {
                    print("Tapped Thrice!")
                }
        }
    }
}

#Preview {
    OnTapGestureWithCount()
}
