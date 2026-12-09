//
//  CharacterRepository.swift
//  
//
//  Created by dayeon on 12/9/26.
//

protocol CharacterRepository {
    func fetchCharacters() -> [CharacterEntity]
}
