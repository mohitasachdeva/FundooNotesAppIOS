import SwiftUI
import SwiftData

struct AddNoteView: View {

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var content = ""
    @State private var selectedColor = "#FFFFFF"

    @State private var isChecklist = false
    @State private var reminderEnabled = false
    @State private var reminderDate = Date()

    let colors = ["#FFFFFF", "#F28B82", "#FBBC04", "#CCFF90"]

    var body: some View {

        NavigationStack {

            Form {

                Section("Note") {
                    TextField("Title", text: $title)

                    TextEditor(text: $content)
                        .frame(height: 150)
                }

                Section("Color") {
                    HStack(spacing: 16) {
                        ForEach(colors, id: \.self) { color in
                            Circle()
                                .fill(Color(hex: color))
                                .frame(width: 30, height: 30)
                                .overlay(
                                    Circle()
                                        .stroke(selectedColor == color ? .blue : .clear,
                                                lineWidth: 2)
                                )
                                .onTapGesture {
                                    selectedColor = color
                                }
                        }
                    }
                }

                Section("Reminder") {
                    Toggle("Enable Reminder", isOn: $reminderEnabled)

                    if reminderEnabled {
                        DatePicker(
                            "Reminder Date",
                            selection: $reminderDate,
                            displayedComponents: [.date, .hourAndMinute]
                        )
                    }
                }

                Section("Checklist") {
                    Toggle("Checklist Note", isOn: $isChecklist)
                }
            }
            .navigationTitle("Add Note")
            .navigationBarTitleDisplayMode(.inline)

            .toolbar {

                ToolbarItem(placement: .confirmationAction) {

                    Button("Save") {

                        let newNote = Note(
                            title: title,
                            content: content,
                            colorHex: selectedColor,
                            isChecklist: isChecklist,
                            reminderDate: reminderEnabled ? reminderDate : nil,
                            checklistItems: []
                        )

                        modelContext.insert(newNote)

                        do {

                            try modelContext.save()

                            if reminderEnabled {
                                NotificationManager.shared.scheduleNotification(
                                    title: title,
                                    body: content,
                                    date: reminderDate
                                )
                            }

                            dismiss()

                        } catch {
                            print(error)
                        }
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}
