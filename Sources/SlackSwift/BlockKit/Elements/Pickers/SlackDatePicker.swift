public struct SlackDatePicker: SlackElement {
    private let type = "datepicker"
    private let action_id: String?
    private let initial_date: String?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialDate: String? = nil, confirm: SlackConfirm? = nil,
        focusOnLoad: Bool? = nil, placeholder: String? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_date = initialDate
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
