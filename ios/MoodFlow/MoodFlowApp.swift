import SwiftUI
import SwiftData

@main
struct MoodFlowApp: App {
    let container: ModelContainer

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }

    init() {
        do {
            let schema = Schema([MoodEntry.self, JournalEntry.self])
            let config = ModelConfig("MoodFlow")
            container = try ModelContainer(for: schema, configurations: config)
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }
}
