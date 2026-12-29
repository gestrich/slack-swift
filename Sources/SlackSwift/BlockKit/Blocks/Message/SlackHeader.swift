public struct SlackHeader: SlackBlock {
    private let type = "header"
    private let text: SlackText
    private let level: Int?
    private let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, text, level
        case blockID = "block_id"
    }

    public init(_ text: String, level: Int? = nil, emoji: Bool = false, blockID: String? = nil) {
        self.text = .plainText(text, emoji: emoji)
        self.level = level
        self.blockID = blockID
    }
}
