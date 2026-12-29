public struct SlackDataTable: SlackBlock {
    public enum Fallback: Encodable {
        case rawText(String)
        case rawNumber(Double, text: String)

        public func encode(to encoder: Encoder) throws {
            switch self {
            case .rawText(let text):
                try SlackTable.Cell.rawText(text).encode(to: encoder)
            case .rawNumber(let value, let text):
                try SlackTable.Cell.rawNumber(value, text: text).encode(to: encoder)
            }
        }
    }

    public enum Cell: Encodable {
        case rawText(String)
        case rawNumber(Double, text: String)
        case richText(SlackRichText)
        case action(SlackButton, fallback: Fallback? = nil)

        private struct Action: Encodable {
            let type = "action_cell"
            let element: SlackButton
            let fallback: Fallback?
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
            case .rawText(let text):
                try SlackTable.Cell.rawText(text).encode(to: encoder)
            case .rawNumber(let value, let text):
                try SlackTable.Cell.rawNumber(value, text: text).encode(to: encoder)
            case .richText(let text):
                try text.encode(to: encoder)
            case .action(let button, let fallback):
                try Action(element: button, fallback: fallback).encode(to: encoder)
            }
        }
    }

    private let type = "data_table"
    private let caption: String
    private let rows: [[Cell]]
    private let page_size, row_header_column_index: Int?
    private let block_id: String?

    public init(
        caption: String, rows: [[Cell]], pageSize: Int? = nil,
        rowHeaderColumnIndex: Int? = nil, blockID: String? = nil
    ) {
        self.caption = caption
        self.rows = rows
        page_size = pageSize
        row_header_column_index = rowHeaderColumnIndex
        block_id = blockID
    }
}
