public struct SlackOverflow: SlackElement {
    private let type = "overflow"
    private let action_id: String?
    private let options: [SlackOption]
    private let confirm: SlackConfirm?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, options: [SlackOption], confirm: SlackConfirm? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.options = options
        self.confirm = confirm
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
