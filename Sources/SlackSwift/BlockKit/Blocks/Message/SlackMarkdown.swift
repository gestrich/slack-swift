public struct SlackMarkdown: SlackBlock {
    private let type = "markdown"
    private let text: String

    public init(_ text: String) {
        self.text = text
    }
}
