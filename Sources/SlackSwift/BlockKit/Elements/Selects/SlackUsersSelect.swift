public struct SlackUsersSelect: SlackElement {
    private let type = "users_select"
    private let action_id: String?
    private let initial_user: String?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialUser: String? = nil, confirm: SlackConfirm? = nil,
        focusOnLoad: Bool? = nil, placeholder: String? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_user = initialUser
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
