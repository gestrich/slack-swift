public struct SlackAuthProvider: SlackBlock {
    private let type = "auth_provider"
    private let value: String
    private let name: SlackText
    private let is_connected: Bool
    private let description: SlackText?
    private let icon_url, auth_url, disconnect_url: String?
    private let connected_identity, connected_context: SlackText?
    private let accessory: SlackOverflow?
    private let fallback: SlackBlockList?
    private let block_id: String?

    public init(
        value: String, name: String, isConnected: Bool, description: String? = nil,
        iconURL: String? = nil, authURL: String? = nil, disconnectURL: String? = nil,
        connectedIdentity: String? = nil, connectedContext: String? = nil,
        accessory: SlackOverflow? = nil, fallback: [any SlackBlock]? = nil, blockID: String? = nil
    ) {
        self.value = value
        self.name = .plainText(name)
        is_connected = isConnected
        self.description = description.map { .plainText($0) }
        icon_url = iconURL
        auth_url = authURL
        disconnect_url = disconnectURL
        connected_identity = connectedIdentity.map { .plainText($0) }
        connected_context = connectedContext.map { .plainText($0) }
        self.accessory = accessory
        self.fallback = fallback.map { SlackBlockList($0) }
        block_id = blockID
    }
}
