//
//  GameSquareView.swift
//  Tic-Tac-Toe
//
//  Created by Craig Davey on 12/4/25.
//

import SwiftUI

struct GameSquareView: View {
    var color: Color
    
    var body: some View {
        Circle()
            .foregroundStyle(color).opacity(0.6)
    }
}
