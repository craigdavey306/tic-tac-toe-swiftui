//
//  Move.swift
//  Tic-Tac-Toe
//
//  Created by Craig Davey on 12/4/25.
//

import SwiftUI

enum Player {
    case human, computer
}

struct Move {
    let player: Player
    let boardIndex: Int

    var indicator: String {
        return player == .human ? "xmark" : "circle"
    }
}
