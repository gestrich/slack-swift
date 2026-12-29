public struct SlackNumberInput: SlackElement {
    private let type = "number_input"
    private let action_id: String?
    private let is_decimal_allowed: Bool
    private let initial_value: String?
    private let min_value: String?
    private let max_value: String?
    private let dispatch_action_config: SlackDispatchActionConfig?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, isDecimalAllowed: Bool, initialValue: String? = nil, minValue: String? = nil,
        maxValue: String? = nil, dispatchActionConfig: SlackDispatchActionConfig? = nil,
        focusOnLoad: Bool? = nil, placeholder: String? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.is_decimal_allowed = isDecimalAllowed
        self.initial_value = initialValue
        self.min_value = minValue
        self.max_value = maxValue
        self.dispatch_action_config = dispatchActionConfig
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
