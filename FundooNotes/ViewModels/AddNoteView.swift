import SwiftUI
import SwiftData

struct AddNoteView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var title = ""
    @State private var content = ""
    @State private var selectedColor = "#FFFFFF"
    @State private var isChecklist = false
    
    
    let colors = ["#FFFFFF", "#F28B82", "#FBBC04", "#CCFF90"]
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Title", text: $title)
                TextEditor(text: $content)
                    .frame(height: 150)
                
                // HStack को Form के अंदर रखें
                HStack {
                    ForEach(colors, id: \.self) { color in
                        Circle()
                            .fill(Color(hex: color))
                            .frame(width: 30, height: 30)
                            .onTapGesture { selectedColor = color }
                            .overlay(
                                Circle().stroke(Color.gray, lineWidth: selectedColor == color ? 2 : 0)
                            )
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Add Note")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        // यहाँ selectedColor पास करना जरूरी है
                        let newNote = Note(title: title, content: content, colorHex: selectedColor)
                        modelContext.insert(newNote)
                        try? modelContext.save()
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
                
            }
            Toggle("Is this a Checklist?", isOn: $isChecklist)

            if isChecklist {
                // यहाँ लिस्ट आइटम जोड़ने का लॉजिक (TextField + Add Button)
            } else {
                TextEditor(text: $content)
            }
        }
    }
}
