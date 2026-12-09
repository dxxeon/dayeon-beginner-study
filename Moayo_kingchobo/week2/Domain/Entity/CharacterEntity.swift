//
//  Character.swift
//  
//
//  Created by dayeon on 12/9/26.
//

import Foundation

enum CharacterColor { case pink, blue, yellow }

struct CharacterEntity: Identifiable, Hashable {
    let id = UUID()
    let nameKor: String
    let nameJap: String
    let nameEng: String
    let color: CharacterColor
    let listImageName: String
    let imageName: String
    let birthday: String
    let motif: String
    let description: String
}

