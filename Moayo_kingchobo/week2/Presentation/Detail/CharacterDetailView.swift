//
//  CharacterDetailView.swift
//  
//
//  Created by dayeon on 12/9/26.
//


import SwiftUI

struct CharacterDetailView: View {
    let viewModel: CharacterDetailViewModel

    var body: some View {
        let character = viewModel.character

        VStack(spacing: 0) {
            DetailHeaderView(
                nameKor: character.nameKor,
                nameJap: character.nameJap,
                nameEng: character.nameEng,
                fgColor: character.color.fgColor,
                bgColor: character.color.bgColor
            )

            Image(character.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 347)

            ForEach(viewModel.infoItems) { item in
                DetailInfoView(
                    infoLabel: item.label,
                    infoContent: item.content,
                    fgColor: character.color.fgColor,
                    bgColor: character.color.bgColor
                )
            }
        }
        .overlay(Rectangle().stroke(character.color.bgColor, lineWidth: 1))
        .padding(.horizontal, 20)
    }
}