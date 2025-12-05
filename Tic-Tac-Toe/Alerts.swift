//
//  Alerts.swift
//  Tic-Tac-Toe
//
//  Created by Craig Davey on 12/4/25.
//

import SwiftUI

struct AlertItem: Identifiable {
    let id = UUID()
    var title: Text
    var message: Text
    var buttonTitle: Text
}

struct AlertContext {
    static let humanWin = AlertItem(title: Text("You Win!"), message: Text("Congratulations!"), buttonTitle: Text("Play Again?"))
    static let aiWin = AlertItem(title: Text("AI Wins!"), message: Text("Try Again!"), buttonTitle: Text("Rematch?"))
    static let draw = AlertItem(title: Text("It's a Draw!"), message: Text("Play Again?"), buttonTitle: Text("Play Again"))
}

