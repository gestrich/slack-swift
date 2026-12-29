public struct SlackMultiStaticSelect: SlackElement {
    private let type = "multi_static_select"
    private let action_id: String?
    private let options: [SlackOption]?
    private let option_groups: [SlackOptionGroup]?
    private let initial_options: [SlackOption]?
    private let max_selected_items: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, options: [SlackOption]? = nil, optionGroups: [SlackOptionGroup]? = nil,
        initialOptions: [SlackOption]? = nil, maxSelectedItems: Int? = nil, confirm: SlackConfirm? = nil,
        focusOnLoad: Bool? = nil, placeholder: String? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.options = options
        self.option_groups = optionGroups
        self.initial_options = initialOptions
        self.max_selected_items = maxSelectedItems
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
