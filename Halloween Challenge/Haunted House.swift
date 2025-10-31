//
//  Haunted House.swift
//  Halloween Challenge
//
//  Created by McKenzie, Cameron - Student on 10/31/25.
//

import Foundation

struct HauntedHouse: Identifiable {
    let id = UUID()
    let name: String
    let image: String
    let description: String
}

let hauntedHouses: [HauntedHouse] = [
    HauntedHouse(
        name: "Ravenwood Mansion",
        image: "mansion",
        description: "An entire family disappeared here in 1924. The walls still whisper their names…"
    ),
    HauntedHouse(
        name: "Blackwell Hospital",
        image: "hospital",
        description: "First responders swore they saw movement in the morgue long after the fire…"
    )
]
