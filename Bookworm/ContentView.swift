//
//  ContentView.swift
//  Bookworm
//
//  Created by Aaron Lal on 6/10/2025.
//

import SwiftUI


struct ContentView: View {
    @AppStorage("notes") private var notes = ""
    var body: some View { 
        NavigationStack {
            TextEditor(text: $notes)
                .navigationTitle("Notes")
                .padding()
        }
       
    }
}

#Preview {
    ContentView()
}
