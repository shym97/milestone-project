//
//  ContentView.swift
//  milestone project
//
//  Created by Student on 9/29/25.
//

import SwiftUI

struct ContentView: View {
    @State private var gameProp = ["🪨", "📝", "✂️"]
    @State private var playerStat = true
    @State private var compChoice = Int.random(in: 0...2)
    @State private var correctAnswer = Int.random(in: 0...2)
    @State private var gameScore = 0
    @State private var rounds = 0
    @State private var gameEnd = false
    
    var body: some View {
        VStack {
            Text("Rock Paper Scissors")
                .font(.subheadline.weight(.heavy))
            if rounds < 10 {
                Text("Computer picks: \(gameProp[compChoice])")
                //round += 1
            }
            Text("Round \(rounds)/10")
            ForEach(0..<3) { number in
                Button {
                    answer(number)
                } label: {
                    Text(gameProp[number])
                }
                
            }
            Text("Score: \(gameScore)")
        }
    }
    func compVSUser(_ number: Int) {
    }
        
        func answer(_ number: Int) {
            if rounds < 10 {
                rounds += 1
                compChoice = Int.random(in: 0...2)
            } else if
                rounds == 10 {
                gameEnd = true
            } else {
                // do nothing
            }
            
            scoreUpdate(number)
            
            if rounds == 10 {
                gameEnd = true
            }
        }
        
        func scoreUpdate(_ number: Int) {
            if winLose(playerStat: number, compChoice: compChoice) {
                gameScore += 1
            } else if gameScore > 0 {
                gameScore -= 1
            }
        }
    func winLose(playerStat: Int, compChoice: Int) -> Bool {
        return (playerStat == 0 && compChoice == 2) || (playerStat == 1 && compChoice == 0) || (playerStat == 2 && compChoice == 1)
        
        }
    }
        

    
#Preview {
    ContentView()
}
