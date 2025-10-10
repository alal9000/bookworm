//
//  BookwormApp.swift
//  Bookworm
//
//  Created by Aaron Lal on 6/10/2025.
//
import SwiftData
import SwiftUI

@main
struct BookwormApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Student.self)
    }
}
