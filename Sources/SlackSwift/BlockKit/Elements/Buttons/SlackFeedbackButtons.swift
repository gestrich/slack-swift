public struct SlackFeedbackButtons: SlackElement {
    private let type = "feedback_buttons"
    private let action_id: String?
    private let positive_button: SlackFeedbackButton
    private let negative_button: SlackFeedbackButton
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, positiveButton: SlackFeedbackButton, negativeButton: SlackFeedbackButton,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.positive_button = positiveButton
        self.negative_button = negativeButton
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
