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
