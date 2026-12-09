//
//  CharacterListViewModel.swift
//  
//
//  Created by dayeon on 12/9/26.
//


import SwiftUI
import Observation

@Observable
final class CharacterListViewModel {
    private let fetchCharactersUseCase: FetchCharactersUseCase

    var characters: [CharacterEntity] = []
    var selectedCharacter: CharacterEntity? = nil

    init(fetchCharactersUseCase: FetchCharactersUseCase) {
        self.fetchCharactersUseCase = fetchCharactersUseCase
    }

    func fetchCharacters() {
        characters = fetchCharactersUseCase.execute()
    }

    func selectCharacter(_ character: CharacterEntity) {
        selectedCharacter = character
    }
}