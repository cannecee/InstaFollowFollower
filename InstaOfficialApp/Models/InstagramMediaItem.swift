import Foundation

struct InstagramMediaItem: Decodable, Identifiable {
    let id: String
    let caption: String?
    let mediaType: String
    let mediaURL: URL?
    let thumbnailURL: URL?
    let permalink: String
    let timestamp: Date

    enum CodingKeys: String, CodingKey {
        case id
        case caption
        case mediaType = "media_type"
        case mediaURL = "media_url"
        case thumbnailURL = "thumbnail_url"
        case permalink
        case timestamp
    }

    var permalinkURL: URL {
        URL(string: permalink) ?? URL(string: "https://www.instagram.com")!
    }
}
