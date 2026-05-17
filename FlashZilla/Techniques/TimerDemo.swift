//
//  TimerDemo.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 17/05/2026.
//

import Combine
import SwiftUI

/*
 This tutorial touches three layers:
    1. Foundation — Apple's core library, provides the Timer class
    2. Combine — extends Timer to become a publisher (something that announces value changes)
    3. SwiftUI — listens to that publisher with onReceive()
 */

struct TimerDemo: View {
    let timer = Timer.publish(every: 1, tolerance: 0.5, on: .main, in: .common).autoconnect()
    /*
     1. It asks the timer to fire `every` 1 second.
     2. `tolerance` lets the system fire your timer slightly late if it's convenient — specifically to batch it with other timers firing around the same time. This is called timer coalescing — the CPU wakes up once to handle multiple timers together, then goes back to idling, saving battery. Even without tolerance, Timer is "best effort." The system doesn't guarantee exact timing — it's just more accurate when tolerance is omitted.
     3. It says the timer should run `on` the main thread.
     4. It says the timer should run `in` the common run loop, which is the one you’ll want to use most of the time. (Run loops let iOS handle running code while the user is actively doing something, such as scrolling in a list.)
     5. It `autoconnect()` the timer immediately, which means it will start counting time.
    
     Once the timer starts it will send change announcements that we can monitor in SwiftUI using a new modifier called onReceive().
     */

    @State private var seconds = 0

    var body: some View {
        VStack(spacing: 30) {
            Text(String(seconds))
                .font(.system(size: 100))
                .monospacedDigit()
                .contentTransition(.numericText())
                .animation(.default, value: seconds)

                .onReceive(timer) { time in
                    seconds += 1
                }
            // onReceive() takes two things: a publisher to watch, and a closure to run each time it fires. The time parameter is a Date — the exact moment the timer fired.

            Button("STOP") {
                // Speaking of stopping the timer, it takes a little digging to stop the one we created. You see, the timer property we made is an autoconnected publisher, so we need to go to its upstream publisher to find the timer itself. From there we can connect to the timer publisher, and ask it to cancel itself.
                timer.upstream.connect().cancel()
                // timer is an autoconnected publisher, not the timer itself.
                // .upstream reaches back to the raw Timer.
                // .connect() gets its connection
                // .cancel() stops it.
            }
            .buttonStyle(.glassProminent)
        }
    }
}

#Preview {
    TimerDemo()
}
