public struct SlackMultiExternalSelect: SlackElement {
    private let type = "multi_external_select"
    private let action_id: String?
    private let initial_options: [SlackOption]?
    private let min_query_length: Int?
    private let max_selected_items: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialOptions: [SlackOption]? = nil, minQueryLength: Int? = nil,
        maxSelectedItems: Int? = nil, confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil,
        placeholder: String? = nil, disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_options = initialOptions
        self.min_query_length = minQueryLength
        self.max_selected_items = maxSelectedItems
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}
