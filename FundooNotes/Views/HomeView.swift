import SwiftUI
import SwiftData

struct HomeView: View {

    @Query(sort: \Note.timestamp, order: .reverse)
    private var notes: [Note]

    @State private var showAddNote = false
    @State private var searchText = ""
    @State private var isGridView = true

    private var filteredNotes: [Note] {
        if searchText.isEmpty {
            return notes
        } else {
            return notes.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.content.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                if isGridView {
                    LazyVGrid(
                        columns: [
                            GridItem(.adaptive(minimum: 150))
                        ],
                        spacing: 15
                    ) {
                        ForEach(filteredNotes) { note in
                            NoteCardView(note: note)
                        }
                    }
                    .padding()
                } else {
                    LazyVStack(spacing: 15) {
                        ForEach(filteredNotes) { note in
                            NoteCardView(note: note)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Keep Clone")
            .searchable(
                text: $searchText,
                prompt: "Search notes"
            )
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        withAnimation {
                            isGridView.toggle()
                        }
                    } label: {
                        Image(
                            systemName: isGridView
                            ? "list.bullet"
                            : "square.grid.2x2"
                        )
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddNote = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddNote) {
                AddNoteView()
            }
        }
    }
}

struct NoteCardView: View {

    let note: Note

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            Text(note.title)
                .font(.headline)
                .lineLimit(1)

            Text(note.content)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(4)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color(hex: note.colorHex)
                .opacity(0.3)
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 12)
        )
        .overlay(alignment: .topTrailing) {
            if note.isPinned {
                Image(systemName: "pin.fill")
                    .padding(8)
            }
        }
    }
}

extension Color {
    init(hex: String) {
        switch hex {
        case "#F28B82":
            self = .red
        case "#FBBC04":
            self = .orange
        case "#CCFF90":
            self = .green
        default:
            self = .yellow
        }
    }
}
