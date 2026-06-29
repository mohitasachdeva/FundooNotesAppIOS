import Foundation
import SwiftData
import SwiftUI

@Observable
class NoteViewModel {
    // यहाँ कोई @Published या ObservableObject नहीं चाहिए
    
    @MainActor
    func deleteNote(note: Note, context: ModelContext) {
        withAnimation {
            context.delete(note)
            try? context.save()
        }
    }
    
    @MainActor
    func addNote(context: ModelContext, title: String, content: String) {
        let newNote = Note(title: title, content: content)
        context.insert(newNote)
        try? context.save()
    }
}
