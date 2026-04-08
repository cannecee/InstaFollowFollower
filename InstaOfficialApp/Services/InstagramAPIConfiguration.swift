import Foundation

struct InstagramAPIConfiguration {
    let clientID: String
    let redirectURI: String
    let scopes: [String]
    let authURL: URL
    let tokenURL: URL
    let apiBaseURL: URL
    let profileFields: String
    let mediaFields: String
    let mediaLimit: Int

    static let current = InstagramAPIConfiguration(bundle: .main)

    init(bundle: Bundle) {
        self.clientID = bundle.object(forInfoDictionaryKey: "INSTAGRAM_CLIENT_ID") as? String ?? ""
        self.redirectURI = bundle.object(forInfoDictionaryKey: "INSTAGRAM_REDIRECT_URI") as? String ?? ""
        let scopeString = bundle.object(forInfoDictionaryKey: "INSTAGRAM_SCOPES") as? String ?? ""
        self.scopes = scopeString
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        self.authURL = URL(string: bundle.object(forInfoDictionaryKey: "INSTAGRAM_AUTH_URL") as? String ?? "") ?? URL(string: "https://www.instagram.com")!
        self.tokenURL = URL(string: bundle.object(forInfoDictionaryKey: "INSTAGRAM_TOKEN_URL") as? String ?? "") ?? URL(string: "https://graph.instagram.com")!
        self.apiBaseURL = URL(string: bundle.object(forInfoDictionaryKey: "INSTAGRAM_API_BASE_URL") as? String ?? "") ?? URL(string: "https://graph.instagram.com")!
        self.profileFields = bundle.object(forInfoDictionaryKey: "INSTAGRAM_PROFILE_FIELDS") as? String
            ?? "id,username,account_type,name,biography,website,followers_count,follows_count,media_count"
        self.mediaFields = bundle.object(forInfoDictionaryKey: "INSTAGRAM_MEDIA_FIELDS") as? String
            ?? "id,caption,media_type,media_url,thumbnail_url,permalink,timestamp"
        self.mediaLimit = bundle.object(forInfoDictionaryKey: "INSTAGRAM_MEDIA_LIMIT") as? Int ?? 12
    }

    func validate() throws {
        if clientID.isEmpty { throw InstagramError.missingConfiguration("INSTAGRAM_CLIENT_ID") }
        if redirectURI.isEmpty { throw InstagramError.missingConfiguration("INSTAGRAM_REDIRECT_URI") }
    }

    var callbackScheme: String? {
        URL(string: redirectURI)?.scheme
    }
}
