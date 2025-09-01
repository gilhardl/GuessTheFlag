//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Lucas GILHARD on 01/09/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var countries = [
        "Estonia", "France", "Germany", "Ireland", "Italy", "Monaco",
        "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US",
    ].shuffled()

    @State private var correctAnswer = Int.random(in: 0..<3)
    
    @State private var showingScore = false
    
    @State private var scoreTitle = ""

    var body: some View {
        ZStack {
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.92, green: 0.32, blue: 0.34), location: 0.3)
            ], center: .top, startRadius: 200, endRadius: 700)
                .ignoresSafeArea()

            VStack {
                Spacer()
                
                Text("Guess the Flag")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Spacer()

                VStack(spacing: 40) {
                    VStack() {
                        Text("Tap the flag of")
                            .font(.subheadline)
                            .fontWeight(.heavy)
                            .foregroundStyle(.secondary)
                        Text(countries[correctAnswer])
                            .font(.title)
                            .fontWeight(.semibold)
                            .foregroundStyle(.primary)
                    }
                    
                    VStack(spacing: 30) {
                        ForEach(0..<3) { index in
                            Button {
                                flagTapped(index)
                            } label: {
                                Image(countries[index])
                            }
                            .clipShape(.capsule)
                        }
                    }
                }
                .padding(40)
                .background(.regularMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                
                Spacer()
                Spacer()
            }
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            Text("Your score is ???")
        }
    }
    
    func flagTapped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct"
        } else {
            scoreTitle = "Wrong"
        }

        showingScore = true
    }

    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0..<3)
    }
}

#Preview {
    ContentView()
}
