public struct SlackAlert: SlackBlock {
    public enum Level: String, Encodable { case `default`, info, warning, error, success }

    private let type = "alert"
    private let text: SlackText
    private let level: Level?
    private let block_id: String?

    public init(_ text: SlackText, level: Level? = nil, blockID: String? = nil) {
        self.text = text
        self.level = level
        block_id = blockID
    }
}
