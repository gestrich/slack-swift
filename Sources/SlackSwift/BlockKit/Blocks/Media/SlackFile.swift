/// Slack creates file blocks when a remote file is shared. Incoming webhooks cannot post them.
public struct SlackFile: SlackBlock {
    private let type = "file"
    private let source = "remote"
    private let externalID: String
    private let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, source
        case externalID = "external_id"
        case blockID = "block_id"
    }

    public init(externalID: String, blockID: String? = nil) {
        self.externalID = externalID
        self.blockID = blockID
    }
}
