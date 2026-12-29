public struct SlackWorkflowButton: SlackElement {
    private let type = "workflow_button"
    private let text: SlackText
    private let action_id: String
    private let workflow: SlackWorkflow
    private let style: SlackButtonStyle?
    private let accessibility_label: String?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        _ text: String, actionID: String, workflow: SlackWorkflow, style: SlackButtonStyle? = nil,
        accessibilityLabel: String? = nil, disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.text = .plainText(text)
        self.action_id = actionID
        self.workflow = workflow
        self.style = style
        self.accessibility_label = accessibilityLabel
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
