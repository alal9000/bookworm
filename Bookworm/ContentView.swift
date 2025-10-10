//
//  ContentView.swift
//  Bookworm
//
//  Created by Aaron Lal on 6/10/2025.
//
import SwiftData
import SwiftUI


struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query var students: [Student]
    var body: some View {
        NavigationStack {
            List(students) { student in
                Text(student.name)
            }
            .navigationTitle("Classroom")
            .toolbar {
                Button("Add") {
                    let firstNames = ["Ginny", "Harry", "Hermione", "Luna", "Ron"]
                    let lastNames = ["Weasley", "Potter", "Granger", "Lovegood"]
                    
                    let chosenFirstName = firstNames.randomElement()!
                    let chosenLastName = lastNames.randomElement()!
                    
                    let student = Student(id: UUID(), name: "\(chosenFirstName) \(chosenLastName)")
                    modelContext.insert(student)
                    
                    do {
                         try modelContext.save()
                     } catch {
                          print (error.localizedDescription)
                     }
                    
                     
                }
            }
        }
       
    }
}

#Preview {
    ContentView()
}
