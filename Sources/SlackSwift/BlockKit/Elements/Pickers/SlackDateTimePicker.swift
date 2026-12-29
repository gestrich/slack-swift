public struct SlackDateTimePicker: SlackElement {
    private let type = "datetimepicker"
    private let action_id: String?
    private let initial_date_time: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialDateTime: Int? = nil, confirm: SlackConfirm? = nil,
        focusOnLoad: Bool? = nil, disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_date_time = initialDateTime
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
