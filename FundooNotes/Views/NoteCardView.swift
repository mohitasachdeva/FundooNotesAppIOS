import SwiftUI
import SwiftData

struct NoteCardView: View {
    let note: Note

    @Environment(\.modelContext) private var modelContext
    var viewModel: NoteViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            // Top Row
            HStack {

                Text(note.title)
                    .font(.headline)
                    .lineLimit(1)

                Spacer()

                Button {
                    note.isPinned.toggle()

                    do {
                        try modelContext.save()
                    } catch {
                        print(error)
                    }
                } label: {
                    Image(systemName: note.isPinned ? "pin.fill" : "pin")
                        .foregroundColor(.orange)
                }
            }

            Text(note.content)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(4)

            Spacer()

            // Bottom Row
            HStack {

                Text(note.timestamp.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Spacer()

                Button {
                    viewModel.deleteNote(note: note, context: modelContext)
                } label: {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 170, alignment: .topLeading)
        .background(Color(hex: note.colorHex).opacity(0.3))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(radius: 2)
    }
}
