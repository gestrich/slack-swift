public enum SlackText: SlackElement {
    case plainText(String, emoji: Bool = false)
    case mrkdwn(String, verbatim: Bool = false)

    private enum CodingKeys: CodingKey { case type, text, emoji, verbatim }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .plainText(text, emoji):
            try values.encode("plain_text", forKey: .type)
            try values.encode(text, forKey: .text)
            try values.encode(emoji, forKey: .emoji)
        case let .mrkdwn(text, verbatim):
            try values.encode("mrkdwn", forKey: .type)
            try values.encode(text, forKey: .text)
            try values.encode(verbatim, forKey: .verbatim)
        }
    }
}
