import SwiftUI
import SwiftData

struct AddMoodView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var moodLevel: MoodLevel = .okay
    @State private var energyLevel: Double = 3
    @State private var tags: [String] = []
    @State private var newTag: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("How are you feeling?") {
                    Picker("Mood", selection: $moodLevel) {
                        ForEach(MoodLevel.allCases, id: \.self) { level in
                            HStack {
                                Text(level.emoji)
                                Text(level.label)
                            }.tag(level)
                        }
                    }
                    .pickerStyle(.menu)
                }

                Section("Energy Level") {
                    VStack {
                        Slider(value: $energyLevel, in: 1...5, step: 1)
                        Text("\(Int(energyLevel))/5")
                            .foregroundColor(.secondary)
                    }
                }

                Section("Tags") {
                    HStack {
                        TextField("Add tag...", text: $newTag)
                        Button("Add") {
                            let tag = newTag.trimmingCharacters(in: .whitespaces)
                            if !tag.isEmpty && !tags.contains(tag) {
                                tags.append(tag)
                                newTag = ""
                            }
                        }
                    }
                    if !tags.isEmpty {
                        FlowLayout(spacing: 8) {
                            ForEach(tags, id: \.self) { tag in
                                Text(tag)
                                    .font(.caption)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(Color.blue.opacity(0.2))
                                    .cornerRadius(12)
                                    .onTapGesture {
                                        tags.removeAll { $0 == tag }
                                    }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Log Mood")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let entry = MoodEntry(
                            date: Date(),
                            moodLevel: moodLevel,
                            energyLevel: Int(energyLevel),
                            tags: tags
                        )
                        context.insert(entry)
                        dismiss()
                    }
                }
            }
        }
    }
}

// Simple flow layout for tags
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        var width: CGFloat = 0
        var height: CGFloat = 0
        var x: CGFloat = 0
        var y: CGFloat = 0
        let maxWidth = proposal.width ?? .infinity

        for size in sizes {
            if x + size.width > maxWidth {
                x = 0
                y += size.height + spacing
            }
            x += size.width + spacing
            width = max(width, x)
            height = y + size.height
        }
        return CGSize(width: width, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        var x = bounds.minX
        var y = bounds.minY

        for (index, size) in sizes.enumerated() {
            if x + size.width > bounds.maxX {
                x = bounds.minX
                y += size.height + spacing
            }
            subviews[index].place(at: CGPoint(x: x, y: y), proposal: .unspecified)
            x += size.width + spacing
        }
    }
}
