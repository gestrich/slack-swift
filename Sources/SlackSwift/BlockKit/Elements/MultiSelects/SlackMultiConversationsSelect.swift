public struct SlackMultiConversationsSelect: SlackElement {
    private let type = "multi_conversations_select"
    private let action_id: String?
    private let initial_conversations: [String]?
    private let default_to_current_conversation: Bool?
    private let filter: SlackConversationFilter?
    private let max_selected_items: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialConversations: [String]? = nil,
        defaultToCurrentConversation: Bool? = nil, filter: SlackConversationFilter? = nil,
        maxSelectedItems: Int? = nil, confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil,
        placeholder: String? = nil, disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_conversations = initialConversations
        self.default_to_current_conversation = defaultToCurrentConversation
        self.filter = filter
        self.max_selected_items = maxSelectedItems
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
