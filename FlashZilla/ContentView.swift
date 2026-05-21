//
//  ContentView.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 16/05/2026.
//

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

    var body: some View {
        ZStack {
            Image(.background)
                .resizable()
                .ignoresSafeArea()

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
    }

    func removeCard(at index: Int) {
        cards.remove(at: index)
    }
}

#Preview {
    ContentView()
}
