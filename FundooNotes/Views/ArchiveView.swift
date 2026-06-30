//
//  ArchiveView.swift
//  FundooNotes
//
//  Created by mohita khurana on 30/06/26.
//

import SwiftUI
import SwiftData

struct ArchiveView: View {

    @Query(sort: \Note.timestamp, order: .reverse)
    var notes: [Note]

    @State private var viewModel = NoteViewModel()
    @Environment(\.modelContext) private var modelContext

    var archivedNotes: [Note] {
        notes.filter {
            $0.isArchived && !$0.isDeleted
        }
    }

    var body: some View {

        ScrollView {

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150))]) {

                ForEach(archivedNotes) { note in

                    VStack(alignment: .leading) {

                        Text(note.title)
                            .font(.headline)

                        Text(note.content)
                            .lineLimit(3)

                        HStack {

                            Button("Unarchive") {

                                viewModel.unArchiveNote(
                                    note: note,
                                    context: modelContext
                                )
                            }

                            Spacer()

                            Button("Trash") {

                                viewModel.deleteNote(
                                    note: note,
                                    context: modelContext
                                )
                            }
                            .foregroundStyle(.red)
                        }
                    }
                    .padding()
                    .background(Color(hex: note.colorHex).opacity(0.3))
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                }            }
        }
        .navigationTitle("Archive")
    }
}
