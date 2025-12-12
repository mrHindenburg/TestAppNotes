//
//  AddNoteView.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 11.12.2025.
//

import SwiftUI
import SwiftData

struct AddNoteView: View {
    
    @Environment(DataController.self) var dataController
    @Environment(AlertManager.self) var alertManager
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel = AddNoteVm()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                TextField("Note title", text: $viewModel.noteTitle)
                    .padding()
                    .glassEffect()
                    
                TextEditor(text: $viewModel.noteText)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 0)
                    .padding(8)
                    .background(.ultraThinMaterial)
                    .frame(maxHeight: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                
                Button(action: {
                    Task {
                        if await viewModel.saveNote(dataController: dataController, alertManager: alertManager) {
                            dismiss()
                        }
                    }
                }) {
                    Text("Save")
                        .font(.title)
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .buttonStyle(.glass)
            }
            .padding()
            .navigationTitle("New note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .close) {
                        dismiss()
                    }
                }
            }
        }
    }
}
