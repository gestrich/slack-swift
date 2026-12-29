public struct SlackLayout: SlackBlock {
    public enum GridLines: String, Encodable { case none, rows, outer }
    public enum Width: String, Encodable { case narrow, standard, wide }
    public enum Alignment: String, Encodable { case start, center, end }

    public struct Item: Encodable {
        private let block: SlackAnyBlock
        private let width: Width?
        private let horizontal_alignment: Alignment?

        public init(_ block: any SlackBlock, width: Width? = nil, horizontalAlignment: Alignment? = nil) {
            self.block = SlackAnyBlock(block)
            self.width = width
            horizontal_alignment = horizontalAlignment
        }
    }

    private struct Row: Encodable { let items: [Item] }

    private let type = "layout"
    private let label: String
    private let rows: [Row]
    private let is_label_visible: Bool?
    private let grid_lines: GridLines?
    private let fallback: SlackBlockList?
    private let block_id: String?

    public init(
        label: String, rows: [[Item]], isLabelVisible: Bool? = nil,
        gridLines: GridLines? = nil, fallback: [any SlackBlock]? = nil, blockID: String? = nil
    ) {
        self.label = label
        self.rows = rows.map(Row.init(items:))
        is_label_visible = isLabelVisible
        grid_lines = gridLines
        self.fallback = fallback.map { SlackBlockList($0) }
        block_id = blockID
    }
}
