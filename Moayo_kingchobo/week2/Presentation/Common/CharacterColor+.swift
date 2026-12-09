//
//  CharacterColor+.swift
//  
//
//  Created by dayeon on 12/9/26.
//

import SwiftUI

extension CharacterColor {
    var bgColor: Color {
        switch self {
        case .pink: return .appPink
        case .blue: return .appBlue
        case .yellow: return .appYellow
        }
    }

    var fgColor: Color {
        switch self {
        case .pink, .blue: return .white
        case .yellow: return .appPink
        }
    }
}
