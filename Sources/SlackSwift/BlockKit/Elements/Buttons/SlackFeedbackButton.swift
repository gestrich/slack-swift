public struct SlackFeedbackButton: Encodable {
    private let text: SlackText
    private let value: String
    private let accessibility_label: String?

    public init(_ text: String, value: String, accessibilityLabel: String? = nil) {
        self.text = .plainText(text)
        self.value = value
        self.accessibility_label = accessibilityLabel
    }
}
