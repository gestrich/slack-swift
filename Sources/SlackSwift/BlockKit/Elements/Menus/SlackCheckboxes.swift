public struct SlackCheckboxes: SlackElement {
    private let type = "checkboxes"
    private let action_id: String?
    private let options: [SlackOption]
    private let initial_options: [SlackOption]?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let visible_to_user_ids: [String]?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, options: [SlackOption], initialOptions: [SlackOption]? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, visibleToUserIDs: [String]? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.options = options
        self.initial_options = initialOptions
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.visible_to_user_ids = visibleToUserIDs
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
