//
//  GameView.swift
//  Tic-Tac-Toe
//
//  Created by Craig Davey on 12/4/25.
//

import SwiftUI

struct GameView: View {
    @StateObject private var viewModel = GameViewModel()

    
    var body: some View {
        NavigationView {
            VStack {
                Spacer()
                
                Text("Tic-Tac-Toe")
                    .font(.largeTitle)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.bottom)
                    
                LazyVGrid(columns: viewModel.columns, spacing: 10) {
                    ForEach(0..<9) { i in
                        ZStack {
                            GameSquareView(color: Color.blue)
                            PlayerIndicatorView(systemImageName: viewModel.moves[i]?.indicator ?? "")
                        }
                        .onTapGesture {
                            viewModel.processPlayerMove(for: i)
                        }
                    }
                }
                Spacer()
            }
            .disabled(viewModel.isGameboardDisabled)
            .padding()
            .alert(item: $viewModel.alertItem, content: {alertItem in
                Alert(title: alertItem.title,
                      message: alertItem.message,
                      dismissButton: .default(alertItem.buttonTitle, action: viewModel.resetGame))
            })
        }
    }
}



#Preview {
    GameView()
}
