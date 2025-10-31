//
//  EMFView.swift
//  Halloween Challenge
//
//  Created by McKenzie, Cameron - Student on 10/31/25.
//

import SwiftUI

struct EMFJumpscareView: View {
    let houseName: String
    let backgroundImage: String
    let ghostImageName: String
    
    @State private var emfValue: Int = 0
    @State private var dragAmount: CGSize = .zero
    @State private var showJumpScare: Bool = false
    @State private var rotationAngle: Double = 0
    @State private var ghostScale: CGFloat = 0.1
    @State private var ghostOpacity: Double = 0.0
    @State private var shakeOffset: CGFloat = 0
    @State private var showFlash: Bool = false
    
    var body: some View {
        ZStack {
            Image(backgroundImage)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .rotationEffect(.degrees(rotationAngle))
                .offset(x: shakeOffset)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            rotationAngle = Double(value.translation.width / 10)
                            dragAmount = value.translation
                        }
                        .onEnded { _ in
                            if abs(dragAmount.width) > 30 || abs(dragAmount.height) > 30 {
                                emfValue = 5
                                triggerJumpScare()
                            }
                            dragAmount = .zero
                        }
                )
            
            VStack {
                Spacer()
                Text("EMF: \(emfValue)")
                    .font(.largeTitle.bold())
                    .foregroundColor(emfValue > 0 ? .red : .green)
                    .padding(40)
                    .offset(x: shakeOffset)
            }
            
            if showFlash {
                Color.red.opacity(0.8)
                    .ignoresSafeArea()
                    .transition(.opacity)
            }
            
            if showJumpScare {
                Color.black.opacity(0.8).ignoresSafeArea()
                
                Image(ghostImageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 400)
                    .scaleEffect(ghostScale)
                    .opacity(ghostOpacity)
                    .rotationEffect(.degrees(shakeOffset > 0 ? 5 : -5))
                    .onAppear {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.3, blendDuration: 0)) {
                            ghostScale = 1.5
                            ghostOpacity = 1.0
                        }
                        withAnimation(.spring(response: 0.2, dampingFraction: 0.3).delay(0.1)) {
                            ghostScale = 1.0
                        }
                    }
            }
        }
    }
    
    func triggerJumpScare() {
        withAnimation {
            showJumpScare = true
            showFlash = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            withAnimation(.easeOut(duration: 0.1)) {
                showFlash = false
            }
        }
        
        for i in 0..<6 {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.05) {
                withAnimation(.linear(duration: 0.05)) {
                    shakeOffset = (i % 2 == 0 ? 15 : -15)
                }
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            withAnimation(.linear(duration: 0.05)) {
                shakeOffset = 0
            }
        }
    }
}

struct EMFJumpscareView_Previews: PreviewProvider {
    static var previews: some View {
        EMFJumpscareView(
            houseName: "Ravenwood Mansion",
            backgroundImage: "room1",
            ghostImageName: "ghost1"
        )
    }
}
