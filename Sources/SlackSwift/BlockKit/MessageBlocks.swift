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

public struct SlackMarkdown: SlackBlock {
    private let type = "markdown"
    private let text: String

    public init(_ text: String) {
        self.text = text
    }
}

public struct SlackContext: SlackBlock {
    private let type = "context"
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

    public init(_ text: SlackText, blockID: String? = nil) {
        self.init([text], blockID: blockID)
    }
}

public struct SlackActions: SlackBlock {
    private let type = "actions"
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
