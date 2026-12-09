//
//  ListCardView.swift
//  
//
//  Created by dayeon on 12/9/26.
//


import SwiftUI

struct ListCardView: View {
    let character: CharacterEntity
    let onTap: () -> Void

    var body: some View {
        VStack(spacing: 4) {
            Image(character.listImageName)
                .resizable()
                .scaledToFit()
                .frame(width: 68)

            Button(action: onTap) {
                Text(character.nameKor)
                    .font(.system(size: 12, weight: .semibold))
                    .frame(width: 82, height: 40)
                    .foregroundStyle(character.color.fgColor)
                    .background(character.color.bgColor)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .shadow(color: character.color.bgColor, radius: 0, x: 0, y: 2)
            }
        }
    }
}