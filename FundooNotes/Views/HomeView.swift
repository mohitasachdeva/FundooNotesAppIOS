import SwiftUI
import SwiftData

struct HomeView: View {

    @Environment(\.modelContext) private var modelContext

    @Query(sort: \Note.timestamp, order: .reverse)
    private var notes: [Note]

    @State private var viewModel = NoteViewModel()
    @State private var showAddNote = false
    @State private var searchText = ""
    @State private var isGridView = true

    @AppStorage("isDarkMode") private var isDarkMode = false

    private var filteredNotes: [Note] {

        let activeNotes = notes.filter {
            !$0.isArchived && !$0.isDeleted
        }

        let filtered = searchText.isEmpty
            ? activeNotes
            : activeNotes.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.content.localizedCaseInsensitiveContains(searchText)
            }

        return filtered.sorted {
            if $0.isPinned == $1.isPinned {
                return $0.timestamp > $1.timestamp
            }
            return $0.isPinned && !$1.isPinned
        }
    }

    var body: some View {

        NavigationStack {

            ScrollView {

                if isGridView {

                    LazyVGrid(
                        columns: [GridItem(.adaptive(minimum: 150))],
                        spacing: 15
                    ) {

                        ForEach(filteredNotes) { note in
                            NoteCardView(note: note, viewModel: viewModel)
                        }
                    }

                } else {

                    LazyVStack(spacing: 15) {

                        ForEach(filteredNotes) { note in
                            NoteCardView(note: note, viewModel: viewModel)
                        }
                    }
                }
            }
            .padding()
            .navigationTitle("Fundoo Notes")
            .searchable(text: $searchText)

            .toolbar {

                ToolbarItem(placement: .topBarLeading) {

                    Button {

                        withAnimation {
                            isGridView.toggle()
                        }

                    } label: {

                        Image(systemName:
                                isGridView
                              ? "list.bullet"
                              : "square.grid.2x2")
                    }
                }

                ToolbarItemGroup(placement: .topBarTrailing) {

                    Button {

                        isDarkMode.toggle()

                    } label: {

                        Image(systemName:
                                isDarkMode
                              ? "sun.max.fill"
                              : "moon.fill")
                    }
                    NavigationLink {
                        ArchiveView()
                    } label: {
                        Image(systemName: "archivebox")
                    }

                    NavigationLink {
                        TrashView()
                    } label: {
                        Image(systemName: "trash")
                    }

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
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

extension Color {

    init(hex: String) {

        let hex = hex.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0

        Scanner(string: hex).scanHexInt64(&rgb)

        let red = Double((rgb >> 16) & 0xFF) / 255
        let green = Double((rgb >> 8) & 0xFF) / 255
        let blue = Double(rgb & 0xFF) / 255

        self.init(red: red, green: green, blue: blue)
    }
}
