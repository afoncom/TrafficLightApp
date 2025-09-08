//  ContentView.swift
//  TrafficLight
//
//  Created by afon.com on 08.09.2025.
//

import SwiftUI

struct ColorCircleView: View {
    let color: Color
    let opacity: Double
    
    var body: some View {
        Circle()
            .frame(width: 100, height: 100)
            .foregroundColor(color)
            .opacity(opacity)
            .overlay(Circle().stroke(Color.white, lineWidth: 4))
    }
}

#Preview {
    ColorCircleView(color: .red, opacity: 1)
}
