struct SlackAnyBlock: SlackBlock {
    private let block: any SlackBlock

    init(_ block: any SlackBlock) {
        self.block = block
    }

    func encode(to encoder: Encoder) throws {
        try block.encode(to: encoder)
    }
}
