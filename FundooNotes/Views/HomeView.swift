import SwiftUI
import SwiftData // 1. यह इम्पोर्ट करना जरूरी है

struct HomeView: View {
    // 2. ViewModel की जगह अब modelContext और @Query का उपयोग करें
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Note.timestamp, order: .reverse) var notes: [Note]
    
    @State private var showAddNote = false
    let columns = [GridItem(.adaptive(minimum: 150))]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                // 3. यहाँ viewModel.notes की जगह 'notes' का उपयोग करें
                LazyVGrid(columns: columns, spacing: 15) {
                    ForEach(notes) { note in
                        VStack(alignment: .leading) {
                            Text(note.title).font(.headline)
                            Text(note.content).font(.subheadline)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.yellow.opacity(0.3))
                        .cornerRadius(10)
                    }
                }
                .padding()
            }
            .navigationTitle("Keep Clone")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showAddNote = true }) {
                        Image(systemName: "plus")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showAddNote) {
                // 4. यहाँ 'viewModel' पास करने की जरूरत नहीं है
                AddNoteView()
            }
        }
    }
}
