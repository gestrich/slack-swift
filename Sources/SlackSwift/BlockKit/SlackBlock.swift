public protocol SlackBlock: Encodable {}
public protocol SlackElement: Encodable {}

struct SlackAnyBlock: SlackBlock {
    private let block: any SlackBlock

    init(_ block: any SlackBlock) {
        self.block = block
    }

    func encode(to encoder: Encoder) throws {
        try block.encode(to: encoder)
    }
}

struct SlackAnyElement: SlackElement {
    private let element: any SlackElement

    init(_ element: any SlackElement) {
        self.element = element
    }

    func encode(to encoder: Encoder) throws {
        try element.encode(to: encoder)
    }
}

public struct SlackBlockList: Encodable {
    public let blocks: [any SlackBlock]

    public init(_ blocks: [any SlackBlock]) {
        self.blocks = blocks
    }

    public func encode(to encoder: Encoder) throws {
        try blocks.map(SlackAnyBlock.init).encode(to: encoder)
    }
}

struct SlackElementList: Encodable {
    let elements: [any SlackElement]

    init(_ elements: [any SlackElement]) {
        self.elements = elements
    }

    func encode(to encoder: Encoder) throws {
        try elements.map(SlackAnyElement.init).encode(to: encoder)
    }
}

public enum SlackText: SlackElement {
    case plainText(String, emoji: Bool = false)
    case mrkdwn(String, verbatim: Bool = false)

    private enum CodingKeys: CodingKey { case type, text, emoji, verbatim }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .plainText(text, emoji):
            try values.encode("plain_text", forKey: .type)
            try values.encode(text, forKey: .text)
            try values.encode(emoji, forKey: .emoji)
        case let .mrkdwn(text, verbatim):
            try values.encode("mrkdwn", forKey: .type)
            try values.encode(text, forKey: .text)
            try values.encode(verbatim, forKey: .verbatim)
        }
    }
}
