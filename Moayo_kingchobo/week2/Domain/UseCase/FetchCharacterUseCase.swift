//
//  FetchCharacterUseCase.swift
//  
//
//  Created by dayeon on 12/9/26.
//

protocol FetchCharacterUseCase {
    func execute() -> [CharacterEntity]
}

final class DefaultFetchCharacterUseCase: FetchCharacterUseCase {
    private let repository: CharacterRepository
    init(repository: CharacterRepository) { self.repository = repository }
    func execute() -> [CharacterEntity] { repository.fetchCharacters() }
}
