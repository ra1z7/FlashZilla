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

    @State private var cards = [Card](repeating: .example, count: 10)

    @State private var timeRemaining = 60
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    @Environment(\.scenePhase) var scenePhase
    @State private var isActive = true

    var body: some View {
        ZStack {
            Image(.background)
                .resizable()
                .ignoresSafeArea()

            VStack {
                Text("Time: \(timeRemaining)")
                    .font(.title2.bold().monospaced())
                    .foregroundStyle(timeRemaining > 10 ? .white : .red)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(.black.opacity(0.5), in: .capsule)
                    .contentTransition(.numericText())

                ZStack {
                    ForEach(0..<cards.count, id: \.self) { index in
                        CardView(card: cards[index]) {
                            withAnimation {  // other cards will automatically slide up.
                                removeCard(at: index)
                            }
                        }
                        .stacked(at: index, in: cards.count)
                    }
                }
            }

            if differentiateWithoutColor {
                VStack {
                    Spacer()

                    HStack {
                        Image(systemName: "xmark.circle")
                            .padding()
                            .background(.black.opacity(0.7), in: .circle)

                        Spacer()

                        Image(systemName: "checkmark.circle")
                            .padding()
                            .background(.black.opacity(0.7), in: .circle)
                    }
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                    .padding()
                }
            }
        }
        .onReceive(timer) { time in
            guard isActive else { return }

            if timeRemaining > 0 {
                withAnimation {
                    timeRemaining -= 1
                }
            }
        }
        .onChange(of: scenePhase) {
            if scenePhase == .active {
                isActive = true
            } else {
                isActive = false
            }
        }
    }

    func removeCard(at index: Int) {
        cards.remove(at: index)
    }
}

#Preview {
    ContentView()
}
