public struct SlackMultiUsersSelect: SlackElement {
    private let type = "multi_users_select"
    private let action_id: String?
    private let initial_users: [String]?
    private let max_selected_items: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialUsers: [String]? = nil, maxSelectedItems: Int? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, placeholder: String? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_users = initialUsers
        self.max_selected_items = maxSelectedItems
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
