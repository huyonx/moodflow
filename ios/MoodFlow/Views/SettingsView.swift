import SwiftUI

struct SettingsView: View {
    @AppStorage("notificationsEnabled") private var notificationsEnabled = false
    @AppStorage("reminderTime") private var reminderTime: Double = 20 * 60 // 8PM in minutes from midnight
    @AppStorage("syncEnabled") private var syncEnabled = false
    @AppStorage("backendURL") private var backendURL = "http://localhost:8000"

    var body: some View {
        Form {
            Section("Notifications") {
                Toggle("Daily Reminder", isOn: $notificationsEnabled)
                if notificationsEnabled {
                    DatePicker(
                        "Reminder Time",
                        selection: Binding(
                            get: {
                                let minutes = Int(reminderTime)
                                let comps = DateComponents(hour: minutes / 60, minute: minutes % 60)
                                return Calendar.current.date(from: comps) ?? Date()
                            },
                            set: { date in
                                let comps = Calendar.current.dateComponents([.hour, .minute], from: date)
                                reminderTime = Double(comps.hour! * 60 + comps.minute!)
                            }
                        ),
                        displayedComponents: .hourAndMinute
                    )
                }
            }

            Section("Sync") {
                Toggle("Enable Cloud Sync", isOn: $syncEnabled)
                if syncEnabled {
                    TextField("Backend URL", text: $backendURL)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                }
            }

            Section("About") {
                HStack {
                    Text("Version")
                    Spacer()
                    Text("1.0.0")
                        .foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle("Settings")
    }
}
