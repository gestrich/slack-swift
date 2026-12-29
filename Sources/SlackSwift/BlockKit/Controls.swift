public enum SlackButtonStyle: String, Encodable {
    case primary, danger
}

public struct SlackConfirm: Encodable {
    private let title: SlackText
    private let text: SlackText
    private let confirm: SlackText
    private let deny: SlackText
    private let style: SlackButtonStyle?

    public init(title: String, text: SlackText, confirm: String, deny: String, style: SlackButtonStyle? = nil) {
        self.title = .plainText(title)
        self.text = text
        self.confirm = .plainText(confirm)
        self.deny = .plainText(deny)
        self.style = style
    }
}

public struct SlackIcon: Encodable {
    private let type = "icon"
    private let name: String

    public init(_ name: String) {
        self.name = name
    }
}

public struct SlackURLSource: Encodable {
    private let type = "url"
    private let url: String
    private let text: String

    public init(url: String, text: String) {
        self.url = url
        self.text = text
    }
}

public struct SlackOption: Encodable {
    private let text: SlackText
    private let value: String
    private let description: SlackText?
    private let url: String?

    public init(_ text: String, value: String, description: String? = nil, url: String? = nil) {
        self.init(.plainText(text), value: value, description: description.map { .plainText($0) }, url: url)
    }

    public init(_ text: SlackText, value: String, description: SlackText? = nil, url: String? = nil) {
        self.text = text
        self.value = value
        self.description = description
        self.url = url
    }
}

public struct SlackOptionGroup: Encodable {
    private let label: SlackText
    private let options: [SlackOption]

    public init(_ label: String, options: [SlackOption]) {
        self.label = .plainText(label)
        self.options = options
    }
}

public struct SlackConversationFilter: Encodable {
    public enum Kind: String, Encodable {
        case im, mpim, `private`, `public`
    }

    private let include: [Kind]?
    private let exclude_external_shared_channels: Bool?
    private let exclude_bot_users: Bool?

    public init(include: [Kind]? = nil, excludeExternalSharedChannels: Bool? = nil, excludeBotUsers: Bool? = nil) {
        self.include = include
        self.exclude_external_shared_channels = excludeExternalSharedChannels
        self.exclude_bot_users = excludeBotUsers
    }
}

public struct SlackDispatchActionConfig: Encodable {
    public enum Trigger: String, Encodable {
        case enterPressed = "on_enter_pressed"
        case characterEntered = "on_character_entered"
    }

    private let trigger_actions_on: [Trigger]

    public init(_ triggers: [Trigger]) {
        trigger_actions_on = triggers
    }
}

public struct SlackWorkflow: Encodable {
    public struct Parameter: Encodable {
        private let name: String
        private let value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }

    public struct Trigger: Encodable {
        private let url: String
        private let customizable_input_parameters: [Parameter]?

        public init(url: String, parameters: [Parameter]? = nil) {
            self.url = url
            self.customizable_input_parameters = parameters
        }
    }

    private let trigger: Trigger

    public init(trigger: Trigger) {
        self.trigger = trigger
    }
}

public struct SlackFeedbackButton: Encodable {
    private let text: SlackText
    private let value: String
    private let accessibility_label: String?

    public init(_ text: String, value: String, accessibilityLabel: String? = nil) {
        self.text = .plainText(text)
        self.value = value
        self.accessibility_label = accessibilityLabel
    }
}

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

public struct SlackOverflow: SlackElement {
    private let type = "overflow"
    private let action_id: String?
    private let options: [SlackOption]
    private let confirm: SlackConfirm?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, options: [SlackOption], confirm: SlackConfirm? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.options = options
        self.confirm = confirm
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackCheckboxes: SlackElement {
    private let type = "checkboxes"
    private let action_id: String?
    private let options: [SlackOption]
    private let initial_options: [SlackOption]?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let visible_to_user_ids: [String]?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, options: [SlackOption], initialOptions: [SlackOption]? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, visibleToUserIDs: [String]? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.options = options
        self.initial_options = initialOptions
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.visible_to_user_ids = visibleToUserIDs
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackRadioButtons: SlackElement {
    private let type = "radio_buttons"
    private let action_id: String?
    private let options: [SlackOption]
    private let initial_option: SlackOption?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, options: [SlackOption], initialOption: SlackOption? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.options = options
        self.initial_option = initialOption
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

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

public struct SlackTimePicker: SlackElement {
    private let type = "timepicker"
    private let action_id: String?
    private let initial_time: String?
    private let timezone: String?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialTime: String? = nil, timezone: String? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, placeholder: String? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_time = initialTime
        self.timezone = timezone
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackStaticSelect: SlackElement {
    private let type = "static_select"
    private let action_id: String?
    private let options: [SlackOption]?
    private let option_groups: [SlackOptionGroup]?
    private let initial_option: SlackOption?
    private let show_search_input: Bool?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, options: [SlackOption]? = nil, optionGroups: [SlackOptionGroup]? = nil,
        initialOption: SlackOption? = nil, showSearchInput: Bool? = nil, confirm: SlackConfirm? = nil,
        focusOnLoad: Bool? = nil, placeholder: String? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.options = options
        self.option_groups = optionGroups
        self.initial_option = initialOption
        self.show_search_input = showSearchInput
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackExternalSelect: SlackElement {
    private let type = "external_select"
    private let action_id: String?
    private let initial_option: SlackOption?
    private let min_query_length: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialOption: SlackOption? = nil, minQueryLength: Int? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, placeholder: String? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_option = initialOption
        self.min_query_length = minQueryLength
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackConversationsSelect: SlackElement {
    private let type = "conversations_select"
    private let action_id: String?
    private let initial_conversation: String?
    private let default_to_current_conversation: Bool?
    private let filter: SlackConversationFilter?
    private let response_url_enabled: Bool?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialConversation: String? = nil, defaultToCurrentConversation: Bool? = nil,
        filter: SlackConversationFilter? = nil, responseURLEnabled: Bool? = nil, confirm: SlackConfirm? = nil,
        focusOnLoad: Bool? = nil, placeholder: String? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_conversation = initialConversation
        self.default_to_current_conversation = defaultToCurrentConversation
        self.filter = filter
        self.response_url_enabled = responseURLEnabled
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackChannelsSelect: SlackElement {
    private let type = "channels_select"
    private let action_id: String?
    private let initial_channel: String?
    private let response_url_enabled: Bool?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialChannel: String? = nil, responseURLEnabled: Bool? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, placeholder: String? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_channel = initialChannel
        self.response_url_enabled = responseURLEnabled
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackUsersSelect: SlackElement {
    private let type = "users_select"
    private let action_id: String?
    private let initial_user: String?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialUser: String? = nil, confirm: SlackConfirm? = nil,
        focusOnLoad: Bool? = nil, placeholder: String? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_user = initialUser
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackMultiStaticSelect: SlackElement {
    private let type = "multi_static_select"
    private let action_id: String?
    private let options: [SlackOption]?
    private let option_groups: [SlackOptionGroup]?
    private let initial_options: [SlackOption]?
    private let max_selected_items: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, options: [SlackOption]? = nil, optionGroups: [SlackOptionGroup]? = nil,
        initialOptions: [SlackOption]? = nil, maxSelectedItems: Int? = nil, confirm: SlackConfirm? = nil,
        focusOnLoad: Bool? = nil, placeholder: String? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.options = options
        self.option_groups = optionGroups
        self.initial_options = initialOptions
        self.max_selected_items = maxSelectedItems
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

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

public struct SlackMultiConversationsSelect: SlackElement {
    private let type = "multi_conversations_select"
    private let action_id: String?
    private let initial_conversations: [String]?
    private let default_to_current_conversation: Bool?
    private let filter: SlackConversationFilter?
    private let max_selected_items: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialConversations: [String]? = nil,
        defaultToCurrentConversation: Bool? = nil, filter: SlackConversationFilter? = nil,
        maxSelectedItems: Int? = nil, confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil,
        placeholder: String? = nil, disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_conversations = initialConversations
        self.default_to_current_conversation = defaultToCurrentConversation
        self.filter = filter
        self.max_selected_items = maxSelectedItems
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackMultiChannelsSelect: SlackElement {
    private let type = "multi_channels_select"
    private let action_id: String?
    private let initial_channels: [String]?
    private let max_selected_items: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialChannels: [String]? = nil, maxSelectedItems: Int? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, placeholder: String? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_channels = initialChannels
        self.max_selected_items = maxSelectedItems
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackMultiUsersSelect: SlackElement {
    private let type = "multi_users_select"
    private let action_id: String?
    private let initial_users: [String]?
    private let max_selected_items: Int?
    private let confirm: SlackConfirm?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, initialUsers: [String]? = nil, maxSelectedItems: Int? = nil,
        confirm: SlackConfirm? = nil, focusOnLoad: Bool? = nil, placeholder: String? = nil,
        disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_users = initialUsers
        self.max_selected_items = maxSelectedItems
        self.confirm = confirm
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

public struct SlackFileInput: SlackElement {
    private let type = "file_input"
    private let action_id: String?
    private let filetypes: [String]?
    private let max_files: Int?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String? = nil, filetypes: [String]? = nil, maxFiles: Int? = nil, disabled: Bool? = nil,
        disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.filetypes = filetypes
        self.max_files = maxFiles
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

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

public struct SlackRichTextInput: SlackElement {
    private let type = "rich_text_input"
    private let action_id: String
    private let initial_value: SlackRichText?
    private let min_lines: Int?
    private let max_lines: Int?
    private let dispatch_action_config: SlackDispatchActionConfig?
    private let focus_on_load: Bool?
    private let placeholder: SlackText?
    private let disabled: Bool?
    private let disabled_reason: SlackText?

    public init(
        actionID: String, initialValue: SlackRichText? = nil, minLines: Int? = nil, maxLines: Int? = nil,
        dispatchActionConfig: SlackDispatchActionConfig? = nil, focusOnLoad: Bool? = nil,
        placeholder: String? = nil, disabled: Bool? = nil, disabledReason: String? = nil
    ) {
        self.action_id = actionID
        self.initial_value = initialValue
        self.min_lines = minLines
        self.max_lines = maxLines
        self.dispatch_action_config = dispatchActionConfig
        self.focus_on_load = focusOnLoad
        self.placeholder = placeholder.map { .plainText($0) }
        self.disabled = disabledReason == nil ? disabled : true
        self.disabled_reason = disabledReason.map { .plainText($0) }
    }
}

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

public struct SlackURLInput: SlackElement {
    private let type = "url_text_input"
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
