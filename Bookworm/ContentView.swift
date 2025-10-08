//
//  ContentView.swift
//  Bookworm
//
//  Created by Aaron Lal on 6/10/2025.
//

import SwiftUI

struct PushButton: View {
    let title: String
    @Binding var isOn: Bool
    
    var onColors = [Color.red, Color.yellow]
    var offColors = [Color(white: 0.6), Color(white: 0.4)]
    
    var body: some View {
        Button(title) {
            isOn.toggle()
        }
        .padding()
        .background(LinearGradient(colors: isOn ? onColors : offColors, startPoint:  .top, endPoint: .bottom))
        .foregroundStyle(.white)
        .clipShape(.capsule)
        .shadow(radius: isOn ? 0 : 5)
    }
    
}

struct ContentView: View {
    @State private var rememberMe = false
    var body: some View {
        VStack {
            Text(rememberMe ? "On" : "Off")
            PushButton(title: "Remember Me", isOn: $rememberMe)
        }
    }
}

#Preview {
    ContentView()
}
