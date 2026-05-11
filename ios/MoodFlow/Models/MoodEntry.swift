import Foundation
import SwiftData

enum MoodLevel: Int, Codable, CaseIterable {
    case terrible = 1
    case bad = 2
    case okay = 3
    case good = 4
    case great = 5

    var emoji: String {
        switch self {
        case .terrible: return "😞"
        case .bad: return "😕"
        case .okay: return "😐"
        case .good: return "😊"
        case .great: return "🥳"
        }
    }

    var label: String {
        switch self {
        case .terrible: return "Terrible"
        case .bad: return "Bad"
        case .okay: return "Okay"
        case .good: return "Good"
        case .great: return "Great"
        }
    }
}

@Model
final class MoodEntry {
    var id: UUID
    var date: Date
    var moodLevel: MoodLevel
    var energyLevel: Int // 1-5
    var tags: [String]
    var createdAt: Date

    init(date: Date, moodLevel: MoodLevel, energyLevel: Int, tags: [String] = []) {
        self.id = UUID()
        self.date = date
        self.moodLevel = moodLevel
        self.energyLevel = min(max(energyLevel, 1), 5)
        self.tags = tags
        self.createdAt = Date()
    }
}
