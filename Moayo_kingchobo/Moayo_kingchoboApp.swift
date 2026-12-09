// xcode: set sdk=iOS

//
//  Moayo_kingchoboApp.swift
//  Moayo_kingchobo
//
//  Created by dayeon on 10/12/26.
//

import SwiftUI

@main
struct Moayo_kingchoboApp: App {
    var body: some Scene {
        WindowGroup {
            CharacterListView(
                viewModel: CharacterListViewModel(
                    fetchCharactersUseCase: DefaultFetchCharacterUseCase(
                        repository: DefaultCharacterRepository(
                            dataSource: CharacterDataSource()
                        )
                    )
                )
            )
        }
    }
}
