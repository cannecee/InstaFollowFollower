import Foundation

struct InstagramProfile: Decodable {
    let id: String
    let username: String
    let accountType: String?
    let name: String?
    let biography: String?
    let website: String?
    let followersCount: Int?
    let followsCount: Int?
    let mediaCount: Int?

    enum CodingKeys: String, CodingKey {
        case id
        case username
        case accountType = "account_type"
        case name
        case biography
        case website
        case followersCount = "followers_count"
        case followsCount = "follows_count"
        case mediaCount = "media_count"
    }

    var displayName: String {
        if let name, !name.isEmpty {
            return name
        }
        return username
    }

    var websiteURL: URL? {
        guard let website, !website.isEmpty else { return nil }
        return URL(string: website)
    }
}
