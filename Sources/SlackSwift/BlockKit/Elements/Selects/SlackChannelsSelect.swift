public struct SlackChannelsSelect: SlackElement {
    private let type = "channels_select"
    private let action_id: String?
    private let initial_channel: String?
    private let response_url_enabled: Bool?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialChannel: String? = nil, responseURLEnabled: Bool? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, placeholder: String? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_channel = initialChannel
        self.response_url_enabled = responseURLEnabled
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
