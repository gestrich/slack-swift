public struct SlackPlainTextInput: SlackElement {
    private let type = "plain_text_input"
    private let action_id: String?
    private let initial_value: String?
    private let multiline: Bool?
    private let min_length: Int?
    private let max_length: Int?
    private let dispatch_action_config: SlackDispatchActionConfig?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialValue: String? = nil, multiline: Bool? = nil, minLength: Int? = nil,
        maxLength: Int? = nil, dispatchActionConfig: SlackDispatchActionConfig? = nil, focusOnLoad: Bool? = nil,
        placeholder: String? = nil, disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_value = initialValue
        self.multiline = multiline
        self.min_length = minLength
        self.max_length = maxLength
        self.dispatch_action_config = dispatchActionConfig
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
