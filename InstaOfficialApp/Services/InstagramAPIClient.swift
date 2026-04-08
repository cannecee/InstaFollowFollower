import Foundation

struct InstagramAPIClient {
    private let configuration: InstagramAPIConfiguration
    private let accessToken: String
    private let decoder: JSONDecoder

    init(configuration: InstagramAPIConfiguration, accessToken: String) {
        self.configuration = configuration
        self.accessToken = accessToken

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        self.decoder = decoder
    }

    func fetchProfile() async throws -> InstagramProfile {
        let url = try endpoint(
            path: "/me",
            queryItems: [URLQueryItem(name: "fields", value: configuration.profileFields)]
        )
        return try await fetch(url)
    }

    func fetchRecentMedia() async throws -> [InstagramMediaItem] {
        let url = try endpoint(
            path: "/me/media",
            queryItems: [
                URLQueryItem(name: "fields", value: configuration.mediaFields),
                URLQueryItem(name: "limit", value: String(configuration.mediaLimit))
            ]
        )
        let response: MediaResponse = try await fetch(url)
        return response.data
    }

    private func endpoint(path: String, queryItems: [URLQueryItem]) throws -> URL {
        guard var components = URLComponents(url: configuration.apiBaseURL.appendingPathComponent(path), resolvingAgainstBaseURL: false) else {
            throw InstagramError.invalidResponse
        }

        components.queryItems = queryItems + [URLQueryItem(name: "access_token", value: accessToken)]

        guard let url = components.url else {
            throw InstagramError.invalidResponse
        }

        return url
    }

    private func fetch<T: Decodable>(_ url: URL) async throws -> T {
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse, 200..<300 ~= httpResponse.statusCode else {
            throw InstagramError.invalidResponse
        }
        return try decoder.decode(T.self, from: data)
    }
}

private struct MediaResponse: Decodable {
    let data: [InstagramMediaItem]
}
