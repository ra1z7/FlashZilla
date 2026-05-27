//
//  Card.swift
//  FlashZilla
//
//  Created by Purnaman Rai (College) on 20/05/2026.
//

import Foundation

struct Card: Codable {
    let prompt: String
    let answer: String

    static let example = Card(
        prompt: "What is the full form of SSD?",
        answer: "Solid State Drive"
    )
}
