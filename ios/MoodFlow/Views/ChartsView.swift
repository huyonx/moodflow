import SwiftUI
import SwiftData

struct ChartsView: View {
    @Query(sort: \MoodEntry.date, order: .forward) private var moods: [MoodEntry]

    var body: some View {
        List {
            // Mood Distribution
            Section("Mood Distribution") {
                let distribution = Dictionary(grouping: moods, by: \.moodLevel)
                    .mapValues { $0.count }
                let total = moods.count

                if total > 0 {
                    ForEach(MoodLevel.allCases, id: \.self) { level in
                        let count = distribution[level] ?? 0
                        let pct = Double(count) / Double(total) * 100
                        HStack {
                            Text("\(level.emoji) \(level.label)")
                                .frame(width: 100, alignment: .leading)
                            GeometryReader { geo in
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color.blue.opacity(0.6))
                                    .frame(width: geo.size.width * CGFloat(pct / 100), height: 20)
                            }
                            Text("\(Int(pct))%")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .frame(width: 35)
                        }
                    }
                } else {
                    Text("No data yet. Start logging your mood!")
                        .foregroundColor(.secondary)
                }
            }

            // Weekly Streak
            Section("Recent Week") {
                let last7Days = (0..<7).compactMap { dayOffset in
                    let date = Calendar.current.date(byAdding: .day, value: -dayOffset, to: Date())
                    return date
                }.reversed()

                HStack(spacing: 8) {
                    ForEach(last7Days, id: \.self) { date in
                        let dayMood = moods.first {
                            Calendar.current.isDate($0.date, inSameDayAs: date)
                        }
                        VStack(spacing: 4) {
                            Text(dayMood?.moodLevel.emoji ?? "—")
                                .font(.title3)
                            Text(date, format: .dateTime.weekday(.narrow))
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(dayMood != nil ? Color.blue.opacity(0.1) : Color.clear)
                        .cornerRadius(8)
                    }
                }
            }
        }
        .navigationTitle("Trends")
    }
}
