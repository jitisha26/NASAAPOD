import Foundation

final class APODService {

    private let baseURL = "https://api.nasa.gov/planetary/apod"
    private var apiKey: String {
            guard let key = Bundle.main.object(forInfoDictionaryKey: "NASA_API_KEY") as? String else {
                fatalError("NASA_API_KEY not found in Info.plist")
            }
            return key
        }


    func fetchAPOD(date: String?) async throws -> APOD {

        var urlString = "\(baseURL)?api_key=\(apiKey)"
        if let date {
            urlString += "&date=\(date)"
        }

        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        // Rate limit or server error
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponse
        }

        // Decode APOD JSON
        do {
            return try JSONDecoder().decode(APOD.self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
