import Foundation

/// Service for syncing local data with the backend API
actor SyncService {
    static let shared = SyncService()
    private var baseURL: String = "http://localhost:8000"

    enum SyncError: LocalizedError {
        case invalidURL
        case networkError(Error)
        case decodingError(Error)
        case serverError(Int)

        var errorDescription: String? {
            switch self {
            case .invalidURL: return "Invalid backend URL"
            case .networkError(let e): return "Network error: \(e.localizedDescription)"
            case .decodingError(let e): return "Data error: \(e.localizedDescription)"
            case .serverError(let code): return "Server error (HTTP \(code))"
            }
        }
    }

    func configure(url: String) {
        baseURL = url.hasSuffix("/") ? String(url.dropLast()) : url
    }

    // MARK: - Mood Sync

    func uploadMood(_ mood: MoodEntry) async throws {
        guard let url = URL(string: "\(baseURL)/api/moods") else {
            throw SyncError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "id": mood.id.uuidString,
            "date": ISO8601DateFormatter().string(from: mood.date),
            "moodLevel": mood.moodLevel.rawValue,
            "energyLevel": mood.energyLevel,
            "tags": mood.tags
        ]
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (_, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            let statusCode = (response as? HTTPURLResponse)?.statusCode ?? 0
            throw SyncError.serverError(statusCode)
        }
    }

    /// Fetch all moods from the server
    func fetchMoods() async throws -> [MoodEntry] {
        guard let url = URL(string: "\(baseURL)/api/moods") else {
            throw SyncError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw SyncError.serverError((response as? HTTPURLResponse)?.statusCode ?? 0)
        }

        // Decode response
        struct MoodDTO: Codable {
            let id: String
            let date: String
            let moodLevel: Int
            let energyLevel: Int
            let tags: [String]
        }

        do {
            let dtos = try JSONDecoder().decode([MoodDTO].self, from: data)
            // Return decoded entries — caller handles merging with local store
            return [] // Placeholder for actual merge logic
        } catch {
            throw SyncError.decodingError(error)
        }
    }
}
