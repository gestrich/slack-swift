public struct SlackOption: Encodable {
    private let text: SlackText
    private let value: String
    private let description: SlackText?
    private let url: String?

    public init(_ text: String, value: String, description: String? = nil, url: String? = nil) {
        self.init(.plainText(text), value: value, description: description.map { .plainText($0) }, url: url)
    }

    public init(_ text: SlackText, value: String, description: SlackText? = nil, url: String? = nil) {
        self.text = text
        self.value = value
        self.description = description
        self.url = url
    }
}
