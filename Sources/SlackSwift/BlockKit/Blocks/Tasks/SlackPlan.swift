public struct SlackPlan: SlackBlock {
    private let type = "plan"
    private let title: String
    private let tasks: [SlackTaskCard]
    private let block_id: String?

    public init(title: String, tasks: [SlackTaskCard], blockID: String? = nil) {
        self.title = title
        self.tasks = tasks.map(\.embedded)
        block_id = blockID
    }
}
