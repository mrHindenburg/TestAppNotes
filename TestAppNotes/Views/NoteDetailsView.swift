//
//  NoteDetailsView.swift
//  TestAppNotes
//
//  Created by Tymur Batulin on 11.12.2025.


import SwiftUI
import CoreData

struct NoteDetailsView: View {
    
    var note: NoteEntity
    @Environment(\.dismiss) private var dismiss
    @Environment(DataController.self) var dataController
    @State private var isEditing = false
    @State private var editedTitle: String = ""
    @State private var editedDescription: String = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 0) {
                if isEditing {
                    TextField("Title", text: $editedTitle)
                        .onAppear {
                            editedTitle = note.title ?? ""
                            editedDescription = note.text ?? ""
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 0)
                        .padding()
                        .background(.ultraThinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .font(.title2)
                        .fontWeight(.semibold)
                        .padding(.bottom)
                    
                    
                    TextEditor(text: $editedDescription)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 0)
                        .padding(8)
                        .background(.ultraThinMaterial)
                        .frame(maxHeight: .infinity)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    
                } else {
                    VStack {
                        HStack {
                            Text(note.title ?? "No Title")
                                .font(.title)
                            Spacer()
                            
                            Text(note.temp.kelvinToCelsiusRounded + "°C")
                                .font(.title3)
                        
                            
                            if let imageData = note.iconImageData {
                                Image(uiImage: UIImage(data: imageData)!)
                                    .resizable()
                                    .frame(width: 50, height: 50)
                            } else {
                                Image(systemName: "photo.badge.exclamationmark")
                                    .resizable()
                                    .frame(width: 20, height: 20)
                            }
                        }
                        .bold()
                        Divider()
                        
                        Text(note.text ?? "No description")
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                            .font(.callout)
                    }
                }
                Spacer()
            }
            .padding()
            .toolbar {
                ToolbarItem(placement: .principal) {
                    if isEditing {
                        TextField("Title", text: $editedTitle)
                            .font(.title)
                            .multilineTextAlignment(.center)
                    } else {
                        Text(note.title ?? "No Title")
                            .font(.title)
                    }
                }
                
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        withAnimation(.easeInOut) {
                            if isEditing {
                                saveChanges()
                            } else {
                                editedTitle = note.title ?? ""
                                editedDescription = note.text ?? ""
                            }
                            isEditing.toggle()
                        }
                    }) {
                        Text(isEditing ? "Save" : "Edit")
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .close) {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func saveChanges() {
        note.title = editedTitle
        note.text = editedDescription
        
        dataController.save()
    }
}
