public struct SlackConfirm: Encodable {
    private let title: SlackText
    private let text: SlackText
    private let confirm: SlackText
    private let deny: SlackText
    private let style: SlackButtonStyle?

    public init(title: String, text: SlackText, confirm: String, deny: String, style: SlackButtonStyle? = nil) {
        self.title = .plainText(title)
        self.text = text
        self.confirm = .plainText(confirm)
        self.deny = .plainText(deny)
        self.style = style
    }
}
