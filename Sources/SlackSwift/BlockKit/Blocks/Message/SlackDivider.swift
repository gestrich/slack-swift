public struct SlackDivider: SlackBlock {
    private let type = "divider"
    private let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type
        case blockID = "block_id"
    }

    public init(blockID: String? = nil) {
        self.blockID = blockID
    }
}
