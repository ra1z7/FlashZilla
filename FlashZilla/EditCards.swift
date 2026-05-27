//
//  EditCards.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 28/05/2026.
//

import SwiftUI

struct EditCards: View {
    @Environment(\.dismiss) var dismiss

    @State private var cards = [Card]()
    @State private var newPrompt = ""
    @State private var newAnswer = ""

    enum FocusField {
        case prompt, answer
    }

    @FocusState private var focusedField: FocusField?

    var body: some View {
        NavigationStack {
            Form {
                Section("Add New Card") {
                    TextField("Prompt", text: $newPrompt)
                        .focused($focusedField, equals: .prompt)
                        .submitLabel(.next)
                        .onSubmit { focusedField = .answer }
                    TextField("Answer", text: $newAnswer)
                        .focused($focusedField, equals: .answer)
                        .submitLabel(.done)
                    Button("Add Card", action: addCard)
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
                    .onDelete { offsets in
                        cards.remove(atOffsets: offsets)
                    }
                }
            }
            .navigationTitle("Edit Cards")
            .toolbar {
                Button(focusedField != nil ? "Cancel" : "Done") {
                    if focusedField != nil {
                        focusedField = nil
                    } else {
                        dismiss()
                    }
                }
            }
            .onAppear {
                loadCardsFromDisk()
                focusedField = .prompt
            }
        }
    }

    func loadCardsFromDisk() {
        if let savedCards = UserDefaults.standard.data(forKey: "Cards") {
            if let decodedCards = try? JSONDecoder().decode(
                [Card].self,
                from: savedCards
            ) {
                self.cards = decodedCards
            }
        }
    }

    func saveCardsToDisk() {
        if let encodedCards = try? JSONEncoder().encode(cards) {
            UserDefaults.standard.set(encodedCards, forKey: "Cards")
        }
    }

    func addCard() {
        let trimmedPrompt = newPrompt.trimmingCharacters(in: .whitespaces)
        let trimmedAnswer = newAnswer.trimmingCharacters(in: .whitespaces)

        guard !trimmedPrompt.isEmpty && !trimmedAnswer.isEmpty else { return }

        let newCard = Card(prompt: trimmedPrompt, answer: trimmedAnswer)
        cards.insert(newCard, at: 0)
        saveCardsToDisk()

        newPrompt = ""
        newAnswer = ""
    }
}

#Preview {
    EditCards()
}
