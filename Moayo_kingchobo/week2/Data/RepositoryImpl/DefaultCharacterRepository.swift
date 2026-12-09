//
//  DefaultCharacterRepository.swift
//  
//
//  Created by dayeon on 12/9/26.
//

final class DefaultCharacterRepository: CharacterRepository {
    private let dataSource: CharacterDataSource
    init(dataSource: CharacterDataSource) {
        self.dataSource = dataSource
    }
    func fetchCharacters() -> [CharacterEntity] {
        dataSource.fetchCharacters()
    }
}
