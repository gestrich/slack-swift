public enum SlackImageSource {
    case url(String)
    case fileID(String)
    case fileURL(String)
}

public struct SlackImageElement: SlackElement {
    private let type = "image"
    private let altText: String
    private let imageURL: String?
    private let slackFile: [String: String]?

    private enum CodingKeys: String, CodingKey {
        case type
        case altText = "alt_text"
        case imageURL = "image_url"
        case slackFile = "slack_file"
    }

    public init(_ source: SlackImageSource, altText: String) {
        self.altText = altText
        switch source {
        case .url(let url):
            imageURL = url
            slackFile = nil
        case .fileID(let id):
            imageURL = nil
            slackFile = ["id": id]
        case .fileURL(let url):
            imageURL = nil
            slackFile = ["url": url]
        }
    }
}

public struct SlackImage: SlackBlock {
    private let image: SlackImageElement
    private let title: SlackText?
    private let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case title
        case blockID = "block_id"
    }

    public init(_ source: SlackImageSource, altText: String, title: String? = nil, blockID: String? = nil) {
        image = SlackImageElement(source, altText: altText)
        self.title = title.map { .plainText($0) }
        self.blockID = blockID
    }

    public func encode(to encoder: Encoder) throws {
        try image.encode(to: encoder)
        var values = encoder.container(keyedBy: CodingKeys.self)
        try values.encodeIfPresent(title, forKey: .title)
        try values.encodeIfPresent(blockID, forKey: .blockID)
    }
}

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

/// Slack creates file blocks when a remote file is shared. Incoming webhooks cannot post them.
public struct SlackFile: SlackBlock {
    private let type = "file"
    private let source = "remote"
    private let externalID: String
    private let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, source
        case externalID = "external_id"
        case blockID = "block_id"
    }

    public init(externalID: String, blockID: String? = nil) {
        self.externalID = externalID
        self.blockID = blockID
    }
}
