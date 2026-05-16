//
//  OnLongPressGestureDemo.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 16/05/2026.
//

import SwiftUI

struct OnLongPressGestureDemo: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Tap and hold")
                .onLongPressGesture {
                    print("Activated!")
                }
            
            Text("Tap and hold for 5 seconds")
                .onLongPressGesture(minimumDuration: 5) {
                    print("Activated!")
                }
            
            Text("Tap and hold for 2 seconds (show in-progress state)")
                .onLongPressGesture(minimumDuration: 2) {
                    print("Long pressed!")
                } onPressingChanged: { beingTapped in // fires whenever the press starts or ends, true when finger is down, false when lifted
                    
                    if beingTapped {
                        print("Button tapped")
                    } else {
                        print("Finger lifted")
                    }
                }
        }
    }
}

#Preview {
    OnLongPressGestureDemo()
}
