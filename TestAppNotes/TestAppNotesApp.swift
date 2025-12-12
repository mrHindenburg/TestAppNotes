//
//  TestAppNotesApp.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 11.12.2025.
//

import SwiftUI
import CoreData

@main
struct TestAppNotesApp: App {

    @State private var dataController = DataController()
    @State private var alertManager = AlertManager()
    
    var body: some Scene {
        WindowGroup {
            NotesListView()
                .environment(alertManager)
                .environment(dataController)
                .alertModifier(alertManager: alertManager)
        }
    }
}
