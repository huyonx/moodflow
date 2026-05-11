import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \MoodEntry.date, order: .reverse) private var moods: [MoodEntry]

    @State private var showAddMood = false
    @State private var showJournal = false

    var body: some View {
        TabView {
            // Today's Mood
            NavigationStack {
                VStack(spacing: 20) {
                    if let todayMood = moods.first(where: { Calendar.current.isDateInToday($0.date) }) {
                        VStack(spacing: 8) {
                            Text("Today's Mood")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            Text(todayMood.moodLevel.emoji)
                                .font(.system(size: 72))
                            Text(todayMood.moodLevel.label)
                                .font(.title2.bold())
                            HStack {
                                Text("Energy:")
                                ForEach(1...5, id: \.self) { i in
                                    Image(systemName: i <= todayMood.energyLevel ? "bolt.fill" : "bolt")
                                        .foregroundColor(.yellow)
                                }
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(.systemGray6))
                        .cornerRadius(16)
                        .padding(.horizontal)
                    } else {
                        VStack(spacing: 12) {
                            Text("No mood logged today")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            Button("Log Your Mood") {
                                showAddMood = true
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(.systemGray6))
                        .cornerRadius(16)
                        .padding(.horizontal)
                    }

                    // Recent History
                    List {
                        Section("Recent") {
                            ForEach(moods.prefix(7)) { entry in
                                HStack {
                                    Text(entry.moodLevel.emoji)
                                        .font(.title2)
                                    VStack(alignment: .leading) {
                                        Text(entry.date, style: .date)
                                            .font(.subheadline)
                                        Text(entry.moodLevel.label)
                                            .foregroundColor(.secondary)
                                    }
                                    Spacer()
                                    if !entry.tags.isEmpty {
                                        Text(entry.tags.joined(separator: ", "))
                                            .font(.caption)
                                            .foregroundColor(.blue)
                                    }
                                }
                            }
                        }
                    }
                }
                .navigationTitle("MoodFlow")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Log") {
                            showAddMood = true
                        }
                    }
                }
                .sheet(isPresented: $showAddMood) {
                    AddMoodView()
                }
            }
            .tabItem {
                Label("Mood", systemImage: "face.smiling")
            }

            // Journal
            NavigationStack {
                JournalListView()
            }
            .tabItem {
                Label("Journal", systemImage: "book")
            }

            // Charts
            NavigationStack {
                ChartsView()
            }
            .tabItem {
                Label("Trends", systemImage: "chart.xyaxis.line")
            }

            // Settings
            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Label("Settings", systemImage: "gear")
            }
        }
    }
}
