public struct SlackRadioButtons: SlackElement {
    private let type = "radio_buttons"
    private let action_id: String?
    private let options: [SlackOption]
    private let initial_option: SlackOption?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, options: [SlackOption], initialOption: SlackOption? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.options = options
        self.initial_option = initialOption
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
