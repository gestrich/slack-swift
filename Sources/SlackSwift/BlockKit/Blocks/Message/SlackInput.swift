public struct SlackInput: SlackBlock {
    private let type = "input"
    private let label: SlackText
    private let element: SlackAnyElement
    private let hint: SlackText?
    private let optional: Bool?
    private let dispatchAction: Bool?
    private let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, label, element, hint, optional
        case dispatchAction = "dispatch_action"
        case blockID = "block_id"
    }

    public init(
        _ label: String, element: any SlackElement, hint: String? = nil, optional: Bool? = nil,
        dispatchAction: Bool? = nil, blockID: String? = nil
    ) {
        self.label = .plainText(label)
        self.element = SlackAnyElement(element)
        self.hint = hint.map { .plainText($0) }
        self.optional = optional
        self.dispatchAction = dispatchAction
        self.blockID = blockID
    }
}
