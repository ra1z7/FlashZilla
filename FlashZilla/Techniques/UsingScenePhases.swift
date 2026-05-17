//
//  UsingScenePhases.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 17/05/2026.
//

import SwiftUI

struct UsingScenePhases: View {
    @Environment(\.scenePhase) var scenePhase  // reads the current scene phase from SwiftUI's environment. This value is provided automatically by the system; you just read it.

    var body: some View {
        Text("Hello, World!")
            .onChange(of: scenePhase) { _, newPhase in  // fires whenever the phase changes, giving you both the old and new phase so you can respond to the transition.
                if newPhase == .active {  // Visible and fully interactive: App is open, user is using it. On macOS an app’s window might be wholly hidden by another app’s window, but it’s still considered to be active.
                    print("Active")
                } else if newPhase == .inactive {  // Visible but not interactive: Swiping down to reveal Control Center; app switcher
                    print("Inactive")
                } else if newPhase == .background {  // Not visible: User pressed home button
                    print("Background")
                }
                // Notice .inactive is a transition state — you almost always pass through it on the way between .active and .background.
            }
    }

    // You might expect something like appState or isInBackground — but Apple uses scene phase because iPads can run multiple instances of the same app simultaneously, each in their own window (called a scene). So rather than tracking the app's state globally, SwiftUI tracks each scene's state individually.
}

#Preview {
    UsingScenePhases()
}
