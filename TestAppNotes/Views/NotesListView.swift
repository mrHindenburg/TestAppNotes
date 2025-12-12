//
//  ContentView.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 11.12.2025.
//

import SwiftUI
import CoreData

struct NotesListView: View {
    
    @Environment(DataController.self) var dataController
    @Environment(AlertManager.self) var alertManager
    
    @State private var viewModel = NoteListVM()
    @State private var isSheetPresented: Bool = false
    @State private var noteSelection: NoteEntity? = nil
    
    var body: some View {
        NavigationStack {
            VStack {
                if dataController.loadedNotes.isEmpty {
                    Text("No notes yet")
                        .font(.title3)
                        .bold()
                } else {
                    List(dataController.loadedNotes, id: \.self, selection: viewModel.isEditing ? $viewModel.selection : .constant(Set())) { item in
                        if viewModel.isEditing {
                            Text(item.title ?? "No Title")
                        } else {
                            Button(action: {
                                noteSelection = item
                            }, label: {
                                ListRowView(rowItem: item)
                            })
                        }
                    }
                    .environment(\.editMode, .constant(viewModel.isEditing ? .active : .inactive))
                }
                
                Spacer()
                
                HStack {
                    Spacer()
                    
                    Button(action: {
                        isSheetPresented = true
                    }, label: {
                        Image(systemName: "plus")
                            .padding()
                    })
                    .buttonStyle(.glass)
                }
                .padding()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(viewModel.isEditing ? "Done" : "Edit") {
                        viewModel.toggleEditingMode()
                    }
                }
                ToolbarItem(placement: .topBarLeading) {
                    if viewModel.isEditing {
                        Button("Delete") {
                            viewModel.deleteSelected(dataController: dataController, alertManager: alertManager)
                        }
                        .disabled(viewModel.selection.isEmpty)
                    }
                }
            }
        }
        .onAppear {
            dataController.fetch()
        }
        .sheet(isPresented: $isSheetPresented, onDismiss: {
            dataController.fetch()
        }, content: {
            AddNoteView()
        })
        .fullScreenCover(item: $noteSelection) { note in
            NoteDetailsView(note: note)
        }
    }
}
