import Foundation
import SwiftData

@Model
final class JournalEntry {
    var id: UUID
    var date: Date
    var title: String
    var content: String
    var moodRef: UUID?
    var createdAt: Date
    var updatedAt: Date

    init(date: Date, title: String, content: String, moodRef: UUID? = nil) {
        self.id = UUID()
        self.date = date
        self.title = title
        self.content = content
        self.moodRef = moodRef
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}
