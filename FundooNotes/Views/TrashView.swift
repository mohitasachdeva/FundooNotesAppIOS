//
//  TrashView.swift
//  FundooNotes
//
//  Created by mohita khurana on 30/06/26.
//

import SwiftUI
import SwiftData

struct TrashView: View {

    @Environment(\.modelContext) var modelContext

    @Query(sort: \Note.timestamp, order: .reverse)
    var notes: [Note]

    @State private var viewModel = NoteViewModel()

    var deletedNotes: [Note] {

        notes.filter {
            $0.isDeleted
        }
    }

    var body: some View {

        List {

            ForEach(deletedNotes) { note in

                VStack(alignment: .leading) {

                    Text(note.title)

                    HStack {

                        Button("Restore") {

                            viewModel.restoreNote(
                                note: note,
                                context: modelContext
                            )
                        }

                        Spacer()

                        Button("Delete Forever") {

                            viewModel.deleteForever(
                                note: note,
                                context: modelContext
                            )
                        }
                        .foregroundStyle(.red)
                    }
                }
            }
        }
        .navigationTitle("Trash")
    }
}
