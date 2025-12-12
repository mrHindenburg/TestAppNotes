//
//  PersistanceManager.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 12.12.2025.
//

import Foundation
import CoreData


@Observable
class DataController {

    let container = NSPersistentContainer(name: "Note")
    var loadedNotes: [NoteEntity] = []
    
    init() {
        container.loadPersistentStores { description, error in
            if let error = error {
                print("Core Data failed to load: \(error.localizedDescription)")
            }
        }
        fetch()
    }
    
    // MARK: - Fetch (Отримання даних)
    func fetch() {
        let request = NSFetchRequest<NoteEntity>(entityName: "NoteEntity")
        
         request.sortDescriptors = [NSSortDescriptor(key: "date", ascending: false)]
        
        do {
            loadedNotes = try container.viewContext.fetch(request)
        } catch {
            print("Error fetching data: \(error)")
        }
    }
    
    // MARK: - Save
    func save(note: NoteEntity? = nil) {
        if container.viewContext.hasChanges {
            do {
                try container.viewContext.save()
                fetch()
                print("Successly saved!")
            } catch {
                print("Error saving context: \(error)")
            }
        }
    }
    
    // MARK: - Delete
    func delete(note: NoteEntity) {
        container.viewContext.delete(note)
        save()
    }
}
