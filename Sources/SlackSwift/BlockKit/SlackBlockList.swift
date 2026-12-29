public struct SlackBlockList: Encodable {
    public let blocks: [any SlackBlock]

    public init(_ blocks: [any SlackBlock]) {
        self.blocks = blocks
    }

    public func encode(to encoder: Encoder) throws {
        try blocks.map(SlackAnyBlock.init).encode(to: encoder)
    }
}

public extension SlackBlockList {
    init(@SlackBlockBuilder _ content: () -> [any SlackBlock]) {
        self.init(content())
    }
}
