public struct SlackOptionGroup: Encodable {
    private let label: SlackText
    private let options: [SlackOption]

    public init(_ label: String, options: [SlackOption]) {
        self.label = .plainText(label)
        self.options = options
    }
}
