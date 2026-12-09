//
//  CharacterDetailViewModel.swift
//  
//
//  Created by dayeon on 12/9/26.
//

import Foundation

struct InfoItem: Identifiable {
    let label: String
    let content: String
    var id: String { label }
}

final class CharacterDetailViewModel {
    let character: CharacterEntity

    init(character: CharacterEntity) {
        self.character = character
    }

    var infoItems: [InfoItem] {
        [
            InfoItem(label: "생일", content: character.birthday),
            InfoItem(label: "모티브", content: character.motif),
            InfoItem(label: "설명", content: character.description)
        ]
    }
}
