import SwiftUI
import SwiftData

struct NewJournalEntryView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var title: String = ""
    @State private var content: String = ""
    @State private var selectedMood: MoodLevel? = nil

    var body: some View {
        NavigationStack {
            Form {
                Section("Entry") {
                    TextField("Title", text: $title)
                    TextEditor(text: $content)
                        .frame(minHeight: 200)
                }

                Section("Link Mood (optional)") {
                    Picker("Mood", selection: $selectedMood) {
                        Text("None").tag(nil as MoodLevel?)
                        ForEach(MoodLevel.allCases, id: \.self) { mood in
                            HStack {
                                Text(mood.emoji)
                                Text(mood.label)
                            }.tag(mood as MoodLevel?)
                        }
                    }
                }
            }
            .navigationTitle("New Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let entry = JournalEntry(
                            date: Date(),
                            title: title,
                            content: content
                        )
                        context.insert(entry)
                        dismiss()
                    }
                    .disabled(title.isEmpty || content.isEmpty)
                }
            }
        }
    }
}
