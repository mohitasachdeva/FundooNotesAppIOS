import SwiftUI

struct HomeView: View {
    @StateObject var viewModel = NoteViewModel()
    @State private var showAddNote = false // शीट खोलने के लिए वेरिएबल
    let columns = [GridItem(.adaptive(minimum: 150))]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 15) {
                    ForEach(viewModel.notes) { note in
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
            
            // --- यहाँ जोड़ें Toolbar (Plus बटन) ---
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showAddNote = true // बटन दबाते ही शीट खुल जाएगी
                    }) {
                        Image(systemName: "plus")
                            .font(.title2)
                    }
                }
            }
            // --- यहाँ जोड़ें Sheet (NoteDetailView खोलने के लिए) ---
            .sheet(isPresented: $showAddNote) {
                NoteDetailView(viewModel: viewModel)
            }
        }
    }
}
