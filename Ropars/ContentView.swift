//
//  ContentView.swift
//  Ropars
//
//  Created by AJit Kawale on 26/09/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var signs = ["🗿", "📄", "✂️"]       // Moves
    @State private var appMove = "🗿"                    // App's move
    @State private var prompt = "Win"                    // Prompt
    @State private var feedback = ""                     // Correct/Wrong text
    @State private var showingScore = false
    @State private var score = 0                         // Player score
    @State private var turnCount = 0                     // Question number
    @State private var showingFinalScore = false        // End-of-game alert
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.yellow, .black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                // Title
                Text("ROPARS")
                    .font(.system(size: 50, weight: .bold))
                    .foregroundColor(.white)
                
                Text("Rock | Paper | Scissors")
                    .foregroundColor(.white)
                    .font(.title3)
                Spacer()
               
              
                VStack(spacing: 20) {
                    
                    if turnCount < 10 {
                        Text("Turn \(turnCount + 1)/10")
                            .font(.title2.bold())
                            .foregroundColor(.white)
                    }
                    
                    Text("Your goal: \(prompt) against")
                        .font(.title2.bold())
                        .foregroundStyle(.secondary)
                    
                    Text(appMove)
                        .font(.system(size: 150))
                    
                    // Player buttons
                    HStack(spacing: 30) {
                        ForEach(0..<3) { number in
                            let playerMove = signs[number]
                            Button {
                                playerTapped(playerMove)
                            } label: {
                                Text(playerMove)
                                    .font(.system(size: 80))
                            }
                        }
                    }
                    .padding()
                    .background(.regularMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    
                    // Score display
                    Text("Score: \(score)")
                        .font(.title2.bold())
                        .foregroundColor(.white)
                }
                .padding()
                .background(.regularMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                
                Spacer()
            }
            .padding()
        }
        .alert(feedback, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            if feedback == "Correct!" {
                Text("Score = +1")
            } else if feedback == "Wrong!" {
                Text("Score = -1")
            } else {
                Text("Draw!")
            }
        }
        .alert("Game Over", isPresented: $showingFinalScore) {
            Button("Play Again", role: .cancel, action: resetGame)
        } message: {
            Text("Your final score is \(score)/10")
        }
    }
    
    func playerTapped(_ player: String) {
        let correct: Bool
        
        if player == appMove {
            correct = false
            feedback = "Draw!"
        } else if (player == "🗿" && appMove == "✂️") ||
                  (player == "📄" && appMove == "🗿") ||
                  (player == "✂️" && appMove == "📄") {
            correct = (prompt == "Win")
            feedback = correct ? "Correct!" : "Wrong!"
        } else {
            correct = (prompt == "Lose")
            feedback = correct ? "Correct!" : "Wrong!"
        }
        
        if feedback == "Draw!" {
            // do nothing
        } else if correct {
            score += 1
        } else {
            score -= 1
        }
        
        turnCount += 1
        
        if turnCount == 10 {
            showingFinalScore = true
        } else {
            showingScore = true
            askQuestion()
        }
    }
    
    func askQuestion() {
        signs.shuffle()
        appMove = signs.randomElement()!
        prompt = Bool.random() ? "Win" : "Lose"
    }
    
    func resetGame() {
        score = 0
        turnCount = 0
        askQuestion()
    }
}

#Preview {
    ContentView()
}
