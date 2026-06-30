import Foundation
import SwiftData
import SwiftUI

@Observable
class NoteViewModel {

    // MARK: - Add Note
    @MainActor
    func addNote(
        context: ModelContext,
        title: String,
        content: String
    ) {

        let newNote = Note(
            title: title,
            content: content
        )

        context.insert(newNote)
        try? context.save()
    }

    // MARK: - Move to Trash (Soft Delete)
    @MainActor
    func deleteNote(
        note: Note,
        context: ModelContext
    ) {

        note.isDeleted = true
        note.deletedDate = Date()

        try? context.save()
    }

    // MARK: - Restore
    @MainActor
    func restoreNote(
        note: Note,
        context: ModelContext
    ) {

        note.isDeleted = false
        note.deletedDate = nil

        try? context.save()
    }

    // MARK: - Archive
    @MainActor
    func archiveNote(
        note: Note,
        context: ModelContext
    ) {

        note.isArchived = true

        try? context.save()
    }

    // MARK: - Unarchive
    @MainActor
    func unArchiveNote(
        note: Note,
        context: ModelContext
    ) {

        note.isArchived = false

        try? context.save()
    }

    // MARK: - Delete Forever
    @MainActor
    func deleteForever(
        note: Note,
        context: ModelContext
    ) {

        context.delete(note)

        try? context.save()
    }

    // MARK: - Auto Delete After 30 Days
    @MainActor
    func deleteExpiredTrash(context: ModelContext) {

        let descriptor = FetchDescriptor<Note>()

        guard let notes = try? context.fetch(descriptor) else {
            return
        }

        for note in notes {

            guard note.isDeleted else { continue }

            guard let deletedDate = note.deletedDate else { continue }

            let days = Calendar.current.dateComponents(
                [.day],
                from: deletedDate,
                to: Date()
            ).day ?? 0

            if days >= 30 {
                context.delete(note)
            }
        }

        try? context.save()
    }
}
