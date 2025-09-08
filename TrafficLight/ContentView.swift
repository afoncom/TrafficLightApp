//
//  ContentView.swift
//  TrafficLight
//
//  Created by afon.com on 08.09.2025.
//

import SwiftUI

enum CurrentLight {
    case red, yellow, green
}

struct ContentView: View {
    
    @State private var buttonTitle = "START"
    
    @State private var redLightState = 0.3
    @State private var yellowLightState = 0.3
    @State private var greenLightState = 0.3

    @State private var currentLight = CurrentLight.red
    
    private func nextColore() {
        let lightIsOn = 1.0
        let lightIsOff = 0.3
        
        switch currentLight {
        case .red:
            currentLight = .yellow
            greenLightState = lightIsOff
            redLightState = lightIsOn
        case .yellow:
            currentLight = .green
            redLightState = lightIsOff
            yellowLightState = lightIsOn
        case .green:
            currentLight = .red
            greenLightState = lightIsOn
            yellowLightState = lightIsOff
        }
    }
}

extension ContentView {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack (spacing: 20) {
                ColorCircleView(color: .red, opacity: redLightState)
                ColorCircleView(color: .yellow, opacity: yellowLightState)
                ColorCircleView(color: .green, opacity: greenLightState)
                
                Spacer()
                
                StartButtonView(title: buttonTitle) {
                    if buttonTitle == "START" {
                        buttonTitle = "NEXT"
                    }
                    nextColore()
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}

