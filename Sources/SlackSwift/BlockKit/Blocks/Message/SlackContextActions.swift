public struct SlackContextActions: SlackBlock {
    private let type = "context_actions"
    private let elements: SlackElementList
    private let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, elements
        case blockID = "block_id"
    }

    public init(_ elements: [any SlackElement], blockID: String? = nil) {
        self.elements = SlackElementList(elements)
        self.blockID = blockID
    }
}
