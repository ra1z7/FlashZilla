//
//  EditCards.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 28/05/2026.
//

import SwiftUI

struct EditCards: View {
    @Environment(\.dismiss) var dismiss

    @State private var cards = [Card.example]
    @State private var newPrompt = ""
    @State private var newAnswer = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Add New Card") {
                    TextField("Prompt", text: $newPrompt)
                    TextField("Answer", text: $newAnswer)

                    Button("Add Card") {}
                }

                Section(cards.isEmpty ? "" : "All Cards") {
                    ForEach(0..<cards.count, id: \.self) { index in
                        VStack(alignment: .leading) {
                            Text(cards[index].prompt)
                                .font(.headline)
                            Text(cards[index].answer)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Edit Cards")
            .toolbar {
                Button("Done") { dismiss() }
            }
        }
    }
}

#Preview {
    EditCards()
}
