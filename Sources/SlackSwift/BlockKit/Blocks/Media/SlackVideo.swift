public struct SlackVideo: SlackBlock {
    private let type = "video"
    private let videoURL: String
    private let thumbnailURL: String
    private let altText: String
    private let title: SlackText
    private let titleURL: String?
    private let authorName: String?
    private let providerName: String?
    private let providerIconURL: String?
    private let description: SlackText?
    private let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, title, description
        case videoURL = "video_url"
        case thumbnailURL = "thumbnail_url"
        case altText = "alt_text"
        case titleURL = "title_url"
        case authorName = "author_name"
        case providerName = "provider_name"
        case providerIconURL = "provider_icon_url"
        case blockID = "block_id"
    }

    public init(
        _ title: String, videoURL: String, thumbnailURL: String, altText: String,
        titleURL: String? = nil, authorName: String? = nil, providerName: String? = nil,
        providerIconURL: String? = nil, description: String? = nil, blockID: String? = nil
    ) {
        self.title = .plainText(title)
        self.videoURL = videoURL
        self.thumbnailURL = thumbnailURL
        self.altText = altText
        self.titleURL = titleURL
        self.authorName = authorName
        self.providerName = providerName
        self.providerIconURL = providerIconURL
        self.description = description.map { .plainText($0) }
        self.blockID = blockID
    }
}
