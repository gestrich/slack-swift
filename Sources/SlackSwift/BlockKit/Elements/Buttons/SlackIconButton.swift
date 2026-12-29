public struct SlackIconButton: SlackElement {
    private let type = "icon_button"
    private let text: SlackText
    private let icon = "trash"
    private let action_id: String?
    private let value: String?
    private let confirm: SlackConfirm?
    private let accessibility_label: String?
    private let visible_to_user_ids: [String]?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        _ text: String, actionID: String? = nil, value: String? = nil,
        confirm: SlackConfirm? = nil, accessibilityLabel: String? = nil, visibleToUserIDs: [String]? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.text = .plainText(text)
        self.action_id = actionID
        self.value = value
        self.confirm = confirm
        self.accessibility_label = accessibilityLabel
        self.visible_to_user_ids = visibleToUserIDs
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
