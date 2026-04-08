import Foundation

enum InstagramError: LocalizedError {
    case missingConfiguration(String)
    case invalidRedirect
    case tokenExchangeFailed
    case invalidResponse

    var errorDescription: String? {
        switch self {
        case .missingConfiguration(let key):
            return "Missing configuration value for \(key)."
        case .invalidRedirect:
            return "The authentication redirect was invalid."
        case .tokenExchangeFailed:
            return "Could not exchange the authorization code for an access token."
        case .invalidResponse:
            return "The API returned an unexpected response."
        }
    }
}
