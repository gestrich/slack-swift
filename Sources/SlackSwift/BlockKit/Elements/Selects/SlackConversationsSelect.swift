public struct SlackConversationsSelect: SlackElement {
    private let type = "conversations_select"
    private let action_id: String?
    private let initial_conversation: String?
    private let default_to_current_conversation: Bool?
    private let filter: SlackConversationFilter?
    private let response_url_enabled: Bool?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialConversation: String? = nil, defaultToCurrentConversation: Bool? = nil,
        filter: SlackConversationFilter? = nil, responseURLEnabled: Bool? = nil, confirm: SlackConfirm? = nil,
        focusOnLoad: Bool? = nil, placeholder: String? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_conversation = initialConversation
        self.default_to_current_conversation = defaultToCurrentConversation
        self.filter = filter
        self.response_url_enabled = responseURLEnabled
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
