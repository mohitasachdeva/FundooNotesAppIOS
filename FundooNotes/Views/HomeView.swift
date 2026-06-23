import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Note.timestamp, order: .reverse) var notes: [Note]
    
    @State private var showAddNote = false

    @State private var searchText = ""

    var filteredNotes: [Note] {
        if searchText.isEmpty {
            return notes
        } else {
            return notes.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.content.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    // body के अंदर NavigationStack में जोड़ें
    
    let columns = [GridItem(.adaptive(minimum: 150))]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 15) {
                    ForEach(filteredNotes) { note in
                        VStack(alignment: .leading) {
                            Text(note.title).font(.headline)
                            Text(note.content).font(.subheadline)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        // 1. यहाँ कलर का लॉजिक (note.colorHex)
                        .background(Color(hex: note.colorHex).opacity(0.3))
                        .cornerRadius(10)
                        // 2. यहाँ पिन का आइकॉन दिखाएं
                        .overlay(alignment: .topTrailing) {
                            if note.isPinned {
                                Image(systemName: "pin.fill").padding(5)
                            }
                        }
                        // 3. यहाँ स्वाइप करके डिलीट करने का लॉजिक
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                modelContext.delete(note)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                      
                    }
                }
                .padding()
            }
            .navigationTitle("Keep Clone")
            .searchable(text: $searchText, prompt: "Search notes")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showAddNote = true }) {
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

// 4. कलर कनवर्टर (इसे किसी भी फाइल के अंत में रख सकती हैं)
extension Color {
    init(hex: String) {
        // यह एक आसान तरीका है, आप बाद में इसे Hex कोड पढ़ने के लिए अपडेट कर सकती हैं
        switch hex {
        case "#F28B82": self = .red
        case "#FBBC04": self = .orange
        case "#CCFF90": self = .green
        default: self = .yellow
        }
    }
}
