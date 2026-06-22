//
//  AddNoteView.swift
//  FundooNotes
//
//  Created by mohita khurana on 22/06/26.
//
import SwiftUI // यह सबसे जरूरी है
import SwiftData // डेटाबेस के लिए जरूरी है
import Foundation
struct AddNoteView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    @State private var title = ""
    @State private var content = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("Title", text: $title)
                TextEditor(text: $content)
            }
            .toolbar {
                Button("Save") {
                    let newNote = Note(title: title, content: content)
                    modelContext.insert(newNote) // डेटा सेव हो गया!
                    dismiss()
                }
            }
        }
    }
}
