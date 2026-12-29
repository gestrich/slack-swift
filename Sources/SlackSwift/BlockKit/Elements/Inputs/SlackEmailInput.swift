public struct SlackEmailInput: SlackElement {
    private let type = "email_text_input"
    private let action_id: String?
    private let initial_value: String?
    private let dispatch_action_config: SlackDispatchActionConfig?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialValue: String? = nil,
        dispatchActionConfig: SlackDispatchActionConfig? = nil, focusOnLoad: Bool? = nil,
        placeholder: String? = nil, disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_value = initialValue
        self.dispatch_action_config = dispatchActionConfig
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
