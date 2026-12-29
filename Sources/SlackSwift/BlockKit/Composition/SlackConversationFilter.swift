public struct SlackConversationFilter: Encodable {
    public enum Kind: String, Encodable {
        case im, mpim, `private`, `public`
    }

    private let include: [Kind]?
    private let exclude_external_shared_channels: Bool?
    private let exclude_bot_users: Bool?

    public init(include: [Kind]? = nil, excludeExternalSharedChannels: Bool? = nil, excludeBotUsers: Bool? = nil) {
        self.include = include
        self.exclude_external_shared_channels = excludeExternalSharedChannels
        self.exclude_bot_users = excludeBotUsers
    }
}
