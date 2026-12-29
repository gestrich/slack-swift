public struct SlackTaskCard: SlackBlock {
    public enum Status: String, Encodable {
        /// Only tasks embedded in a plan support pending status.
        case pending
        case inProgress = "in_progress", complete, error
    }

    private var type: String? = "task_card"
    private let task_id: String
    private let title: String
    private let status: Status
    private let details, output: SlackRichText?
    private let sources: [SlackURLSource]?
    private let icon: SlackIcon?
    private let hide_title: Bool?
    private var block_id: String?

    public init(
        taskID: String, title: String, status: Status, details: SlackRichText? = nil,
        output: SlackRichText? = nil, sources: [SlackURLSource]? = nil, icon: SlackIcon? = nil,
        hideTitle: Bool? = nil, blockID: String? = nil
    ) {
        task_id = taskID
        self.title = title
        self.status = status
        self.details = details
        self.output = output
        self.sources = sources
        self.icon = icon
        hide_title = hideTitle
        block_id = blockID
    }

    // Tasks nested inside a plan omit the standalone block's type and ID.
    var embedded: Self {
        var task = self
        task.type = nil
        task.block_id = nil
        return task
    }
}
