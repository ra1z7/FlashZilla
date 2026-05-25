//
//  ContentView.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 16/05/2026.
//

import Combine
import SwiftUI

extension View {
    func stacked(at position: Int, in total: Int) -> some View {
        let offset = Double(total - position)
        return self.offset(y: offset * 10)
    }
}

struct ContentView: View {
    @Environment(\.accessibilityDifferentiateWithoutColor)
    var differentiateWithoutColor
    @Environment(\.accessibilityVoiceOverEnabled)
    var accessibilityVoiceOverEnabled

    @State private var cards = [Card](repeating: .example, count: 10)

    @State private var timeRemaining = 60
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    @Environment(\.scenePhase) var scenePhase
    @State private var isTimerActive = true

    var body: some View {
        ZStack {
            Image(decorative: "background")
                .resizable()
                .ignoresSafeArea()

            VStack {
                HStack {
                    Text("Time: \(timeRemaining)")
                        .font(.title2.bold().monospaced())
                        .foregroundStyle(timeRemaining > 10 ? .white : .red)
                        .contentTransition(.numericText())
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(.black.opacity(0.5), in: .capsule)

                    if cards.isEmpty || timeRemaining == 0 {
                        Button {
                            resetCards()
                        } label: {
                            Label(
                                "Start Again",
                                systemImage:
                                    "arrow.trianglehead.clockwise.rotate.90"
                            )
                        }
                        .font(.title2.monospaced())
                        .foregroundStyle(.black)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(.white, in: .capsule)
                    }
                }

                ZStack {
                    ForEach(0..<cards.count, id: \.self) { index in
                        CardView(card: cards[index]) {
                            withAnimation {  // other cards will automatically slide up.
                                removeCard(at: index)
                            }
                        }
                        .stacked(at: index, in: cards.count)
                        .allowsHitTesting(index == cards.count - 1)  // only allow gesture if it's the top card
                        .accessibilityHidden(index < cards.count - 1)  // don't read aloud the cards behind
                    }
                }
                .allowsHitTesting(timeRemaining > 0)
            }

            if differentiateWithoutColor || accessibilityVoiceOverEnabled {
                VStack {
                    Spacer()

                    HStack {
                        Button {
                            withAnimation {
                                removeCard(at: cards.count - 1)
                            }
                        } label: {
                            Image(systemName: "xmark.circle")
                                .padding()
                                .background(.black.opacity(0.7), in: .circle)
                        }
                        .accessibilityLabel("Wrong")
                        .accessibilityHint(
                            "Mark your answer as being incorrect."
                        )

                        Spacer()

                        Button {
                            withAnimation {
                                removeCard(at: cards.count - 1)
                            }
                        } label: {
                            Image(systemName: "checkmark.circle")
                                .padding()
                                .background(.black.opacity(0.7), in: .circle)
                        }
                        .accessibilityLabel("Correct")
                        .accessibilityHint("Mark your answer as being correct.")
                    }
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                    .padding()
                }
            }
        }
        .onReceive(timer) { time in
            guard isTimerActive else { return }

            if timeRemaining > 0 {
                withAnimation {
                    timeRemaining -= 1
                }
            }
        }
        .onChange(of: scenePhase) {
            if scenePhase == .active {
                if !cards.isEmpty {
                    isTimerActive = true
                }
            } else {
                isTimerActive = false
            }
        }
    }

    func removeCard(at index: Int) {
        guard index >= 0 else { return }

        cards.remove(at: index)

        if cards.isEmpty {
            isTimerActive = false
        }
    }

    func resetCards() {
        cards = [Card](repeating: .example, count: 10)
        timeRemaining = 60
        isTimerActive = true
    }
}

#Preview {
    ContentView()
}
