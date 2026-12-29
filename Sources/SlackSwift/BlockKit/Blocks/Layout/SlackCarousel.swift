public struct SlackCarousel: SlackBlock {
    private let type = "carousel"
    private let elements: [SlackCard]
    private let block_id: String?

    public init(_ cards: [SlackCard], blockID: String? = nil) {
        elements = cards
        block_id = blockID
    }
}
