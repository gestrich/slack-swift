public struct SlackTable: SlackBlock {
    private let type = "table"
    public let rows: [[Cell]]
    public let columnSettings: [ColumnSettings]?
    public let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, rows
        case columnSettings = "column_settings"
        case blockID = "block_id"
    }

    public init(rows: [[Cell]], columnSettings: [ColumnSettings]? = nil, blockID: String? = nil) {
        self.rows = rows
        self.columnSettings = columnSettings
        self.blockID = blockID
    }

    public enum Cell: Encodable {
        case rawText(String)
        case rawNumber(Double, text: String)
        case richText(SlackRichText)

        private enum Key: String, CodingKey { case type, text, value }

        public func encode(to encoder: Encoder) throws {
            switch self {
            case .rawText(let text):
                var object = encoder.container(keyedBy: Key.self)
                try object.encode("raw_text", forKey: .type)
                try object.encode(text, forKey: .text)
            case .rawNumber(let number, let text):
                var object = encoder.container(keyedBy: Key.self)
                try object.encode("raw_number", forKey: .type)
                try object.encode(number, forKey: .value)
                try object.encode(text, forKey: .text)
            case .richText(let block):
                try block.encode(to: encoder)
            }
        }
    }

    public struct ColumnSettings: Encodable {
        public enum Alignment: String, Encodable { case left, center, right }

        public let align: Alignment?
        public let isWrapped: Bool?

        private enum CodingKeys: String, CodingKey {
            case align
            case isWrapped = "is_wrapped"
        }

        public init(align: Alignment? = nil, isWrapped: Bool? = nil) {
            self.align = align
            self.isWrapped = isWrapped
        }
    }
}
