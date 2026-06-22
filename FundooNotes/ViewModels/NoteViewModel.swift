//
//  NoteViewModel.swift
//  FundooNotes
//
//  Created by mohita khurana on 22/06/26.
//

import SwiftUI

class NoteViewModel: ObservableObject {
    // @Published का मतलब है कि जब भी ये लिस्ट बदलेगी, UI अपने आप रिफ्रेश हो जाएगा
    @Published var notes: [Note] = []

    init() {
        // टेस्टिंग के लिए कुछ डमी डेटा
        loadDummyNotes()
    }

    func loadDummyNotes() {
        notes = [
            Note(title: "खरीदारी", content: "दूध और ब्रेड लेना है"),
            Note(title: "मीटिंग", content: "कल सुबह 10 बजे")
        ]
    }
    func addNote(title: String, content: String) {
            let newNote = Note(title: title, content: content)
            notes.append(newNote)
        }
}
