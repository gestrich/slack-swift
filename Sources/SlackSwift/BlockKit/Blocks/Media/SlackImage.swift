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
