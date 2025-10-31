//
//  ContentView.swift
//  Halloween Challenge
//
//  Created by McKenzie, Cameron - Student on 10/31/25.
//

import SwiftUI

struct House: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String       
    let description: String
    let ghostImageName: String
    let roomImageName: String
}

struct ContentView: View {
    
    let houses: [House] = [
        House(
            name: "Ravenwood Mansion",
            imageName: "house1",
            description: "(DRAG SCREEN WHEN IN ROOM) An abandoned manor rumored to trap souls forever.",
            ghostImageName: "ghost1",
            roomImageName: "room1"
        ),
        House(
            name: "Blackwell Hospital",
            imageName: "house2",
            description: "(DRAG SCREEN WHEN IN ROOM)        A dark hospital where shadows roam the halls.",
            ghostImageName: "ghost2",
            roomImageName: "room2"
        )
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text("Choose Your Destination")
                        .font(.largeTitle.bold())
                        .foregroundColor(.orange)
                        .shadow(color: .red, radius: 10)
                        .padding(.top, 40)
                    
                    ForEach(houses) { house in
                        NavigationLink(destination: HouseDetailView(house: house)) {
                            VStack {
                                Image(house.imageName)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 300, height: 180)
                                    .clipped()
                                    .cornerRadius(12)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.red, lineWidth: 2)
                                    )
                                    .shadow(radius: 8)
                                
                                Text(house.name)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .padding(.top, 6)
                            }
                        }
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
