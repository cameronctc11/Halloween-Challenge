//
//  HouseDetailView.swift
//  Halloween Challenge
//
//  Created by McKenzie, Cameron - Student on 10/31/25.
//

import SwiftUI

struct HouseDetailView: View {
    let house: House
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    Image(house.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 250)
                        .clipped()
                        .overlay(
                            LinearGradient(gradient: Gradient(colors: [Color.black.opacity(0.5), .clear]), startPoint: .bottom, endPoint: .top)
                        )
                    
                    Text(house.name)
                        .font(.largeTitle.bold())
                        .foregroundColor(.orange)
                        .shadow(color: .red, radius: 10)
                    
                    Text(house.description)
                        .font(.title3)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding()
                    
                    NavigationLink(destination: EMFJumpscareView(
                        houseName: house.name,
                        backgroundImage: house.roomImageName,  
                        ghostImageName: house.ghostImageName)) {
                            Text("BEGIN INVESTIGATION")
                                .font(.headline)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.red.opacity(0.85))
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                        .padding(.horizontal, 40)
                    
                    Spacer()
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct HouseDetailView_Previews: PreviewProvider {
    static var previews: some View {
        let sampleHouse = House(
            name: "Ravenwood Mansion",
            imageName: "house1",
            description: "An abandoned manor rumored to trap souls forever.",
            ghostImageName: "ghost1",
            roomImageName: "room1"
        )
        HouseDetailView(house: sampleHouse)
    }
}



