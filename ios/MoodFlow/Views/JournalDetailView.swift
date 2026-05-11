import SwiftUI

struct JournalDetailView: View {
    let entry: JournalEntry

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(entry.title)
                    .font(.largeTitle.bold())

                Text(entry.date, style: .date)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Divider()

                Text(entry.content)
                    .font(.body)
                    .lineSpacing(6)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
