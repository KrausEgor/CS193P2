//
//  ContentView.swift
//  CS193P
//
//  Created by KRUEGER on 11.02.2026.
//

import SwiftUI
import SwiftData
import CoreData
import AVFoundation

struct ContentView: View {
    
    @State var emojis: [String] = []
    
    let faces = ["😀", "😂", "😍", "😜", "🥹", "🥺", "😬", "🥶", "🥰", "🤠", "😀", "😂", "😍", "😜", "🥹", "🥺", "😬", "🥶", "🥰", "🤠" ]
    let cars = ["🚗", "🚙", "🏎️", "🚕", "🚓", "🚘", "🚖", "🚔","🚗", "🚙", "🏎️", "🚕", "🚓", "🚘", "🚖", "🚔"]
    let people = ["👶", "👧", "👩", "🧑", "👨", "👩‍🦱", "👩‍🦰", "👨‍🦰", "👩‍🦳", "👨‍🦳", "🧓", "👴", "👶", "👧", "👩", "🧑", "👨", "👩‍🦱", "👩‍🦰", "👨‍🦰", "👩‍🦳", "👨‍🦳", "🧓", "👴"]
    
    
    //   @State var cardCount: Int = 4
    var body: some View {
        
        VStack {
            Text("Memorized!")
                .fontDesign(.monospaced)
                .font(.largeTitle)
                .padding()
            ScrollView {
                cards
            }
            
            
            HStack {
                themeButton(title: "Faces", systemImage: "face.smiling.fill", emojis: faces)
                themeButton(title: "Cars", systemImage: "car.fill", emojis: cars)
                themeButton(title: "People", systemImage: "person.3.fill", emojis: people)
            }
            //  .padding()
        }
    }

    
    var cards: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 90))]) {
            ForEach(emojis.indices, id: \.self) { index in
                CardView(content: emojis[index])
                    .aspectRatio(2/3, contentMode: .fit)
            }
        }
        .foregroundColor(.orange)
    }
    
    func themeButton(title: String,
                     systemImage: String,
                     emojis: [String]) -> some View {
        Button {
            self.emojis = (emojis + emojis).shuffled()
        } label: {
            VStack {
                Image(systemName: systemImage).padding()
                    .font(.largeTitle)
                Text(title)
                    .font(.caption)
            }
        }

    }
}

        
        struct CardView: View {
            let content: String
            @State var isFaceUp: Bool = true
            var body: some View {
                ZStack {
                    let base = RoundedRectangle(cornerRadius: 23)
                    Group {
                        base.fill(.regularMaterial)
                        base.strokeBorder(lineWidth: 2)
                        Text(content)
                            .font(.largeTitle)
                        
                    }
                    .opacity(isFaceUp ? 1 : 0)
                    base.fill().opacity(isFaceUp ? 0 : 1)
                }
                .onTapGesture {
                    isFaceUp.toggle()
                }
            }
        }
        #Preview {
            ContentView()
                .modelContainer(for: Item.self, inMemory: true)
        }
        
