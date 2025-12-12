//
//  NoteListVM.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 12.12.2025.
//  

import Foundation


import Foundation
import CoreData

@Observable
class NoteListVM {
    
    var selection = Set<NoteEntity>()
    var isEditing: Bool = false
    
    func toggleEditingMode() {
        if isEditing {
            selection.removeAll()
        }
        isEditing.toggle()
    }
    
    func deleteSelected(dataController: DataController, alertManager: AlertManager) {
        guard !selection.isEmpty else {
            alertManager.showWarning(message: "Please select notes to delete")
            return
        }
        
        let count = selection.count
        
        for note in selection {
            dataController.delete(note: note)
        }
        
        alertManager.showSuccess(message: "Deleted \(count) note\(count == 1 ? "" : "s")")
        selection.removeAll()
    }
}
