public struct SlackSection: SlackBlock {
    private let type = "section"
    private let text: SlackText?
    private let fields: [SlackText]?
    private let accessory: SlackAnyElement?
    private let expand: Bool?
    private let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, text, fields, accessory, expand
        case blockID = "block_id"
    }

    public init(
        _ text: SlackText, fields: [SlackText]? = nil, accessory: (any SlackElement)? = nil,
        expand: Bool? = nil, blockID: String? = nil
    ) {
        self.text = text
        self.fields = fields
        self.accessory = accessory.map(SlackAnyElement.init)
        self.expand = expand
        self.blockID = blockID
    }

    public init(
        fields: [SlackText], accessory: (any SlackElement)? = nil,
        expand: Bool? = nil, blockID: String? = nil
    ) {
        self.text = nil
        self.fields = fields
        self.accessory = accessory.map(SlackAnyElement.init)
        self.expand = expand
        self.blockID = blockID
    }
}
