public struct SlackButton: SlackElement {
    private let type = "button"
    private let text: SlackText
    private let action_id: String?
    private let value: String?
    private let url: String?
    private let style: SlackButtonStyle?
    private let confirm: SlackConfirm?
    private let accessibility_label: String?
    private let agent_prompt: String?
    private let agent_prompt_display: String?
    private let visible_to_user_ids: [String]?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        _ text: String, actionID: String? = nil, value: String? = nil, url: String? = nil,
        style: SlackButtonStyle? = nil, confirm: SlackConfirm? = nil, accessibilityLabel: String? = nil,
        agentPrompt: String? = nil, agentPromptDisplay: String? = nil, visibleToUserIDs: [String]? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.text = .plainText(text)
        self.action_id = actionID
        self.value = value
        self.url = url
        self.style = style
        self.confirm = confirm
        self.accessibility_label = accessibilityLabel
        self.agent_prompt = agentPrompt
        self.agent_prompt_display = agentPromptDisplay
        self.visible_to_user_ids = visibleToUserIDs
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
