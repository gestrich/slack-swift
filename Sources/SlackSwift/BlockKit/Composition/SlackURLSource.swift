public struct SlackURLSource: Encodable {
    private let type = "url"
    private let url: String
    private let text: String

    public init(url: String, text: String) {
        self.url = url
        self.text = text
    }
}
