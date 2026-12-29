public struct SlackAlert: SlackBlock {
    public enum Level: String, Encodable { case `default`, info, warning, error, success }

    private let type = "alert"
    private let text: SlackText
    private let level: Level?
    private let block_id: String?

    public init(_ text: SlackText, level: Level? = nil, blockID: String? = nil) {
        self.text = text
        self.level = level
        block_id = blockID
    }
}

public struct SlackAuthProvider: SlackBlock {
    private let type = "auth_provider"
    private let value: String
    private let name: SlackText
    private let is_connected: Bool
    private let description: SlackText?
    private let icon_url, auth_url, disconnect_url: String?
    private let connected_identity, connected_context: SlackText?
    private let accessory: SlackOverflow?
    private let fallback: SlackBlockList?
    private let block_id: String?

    public init(
        value: String, name: String, isConnected: Bool, description: String? = nil,
        iconURL: String? = nil, authURL: String? = nil, disconnectURL: String? = nil,
        connectedIdentity: String? = nil, connectedContext: String? = nil,
        accessory: SlackOverflow? = nil, fallback: [any SlackBlock]? = nil, blockID: String? = nil
    ) {
        self.value = value
        self.name = .plainText(name)
        is_connected = isConnected
        self.description = description.map { .plainText($0) }
        icon_url = iconURL
        auth_url = authURL
        disconnect_url = disconnectURL
        connected_identity = connectedIdentity.map { .plainText($0) }
        connected_context = connectedContext.map { .plainText($0) }
        self.accessory = accessory
        self.fallback = fallback.map { SlackBlockList($0) }
        block_id = blockID
    }
}

public struct SlackCard: SlackBlock {
    private let type = "card"
    private let title, subtitle, body, subtext: SlackText?
    private let hero_image, icon: SlackImageElement?
    private let slack_icon: SlackIcon?
    private let actions: [SlackButton]?
    private let block_id: String?

    public init(
        title: SlackText? = nil, subtitle: SlackText? = nil, body: SlackText? = nil,
        subtext: SlackText? = nil, heroImage: SlackImageElement? = nil,
        icon: SlackImageElement? = nil, slackIcon: SlackIcon? = nil,
        actions: [SlackButton]? = nil, blockID: String? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.body = body
        self.subtext = subtext
        hero_image = heroImage
        self.icon = icon
        slack_icon = slackIcon
        self.actions = actions
        block_id = blockID
    }
}

public struct SlackCarousel: SlackBlock {
    private let type = "carousel"
    private let elements: [SlackCard]
    private let block_id: String?

    public init(_ cards: [SlackCard], blockID: String? = nil) {
        elements = cards
        block_id = blockID
    }
}

public struct SlackContainer: SlackBlock {
    public enum Width: String, Encodable { case narrow, standard, wide, full }

    private let type = "container"
    private let title, subtitle: SlackText?
    private let rich_text_title: SlackRichText?
    private let child_blocks: SlackBlockList
    private let width: Width?
    private let icon: SlackImageElement?
    private let is_collapsible, default_collapsed, has_header_divider: Bool?
    private let block_id: String?

    public init(
        title: String? = nil, richTextTitle: SlackRichText? = nil, subtitle: SlackText? = nil,
        childBlocks: [any SlackBlock], width: Width? = nil, icon: SlackImageElement? = nil,
        isCollapsible: Bool? = nil, defaultCollapsed: Bool? = nil,
        hasHeaderDivider: Bool? = nil, blockID: String? = nil
    ) {
        self.title = title.map { .plainText($0) }
        rich_text_title = richTextTitle
        self.subtitle = subtitle
        child_blocks = SlackBlockList(childBlocks)
        self.width = width
        self.icon = icon
        is_collapsible = isCollapsible
        default_collapsed = defaultCollapsed
        has_header_divider = hasHeaderDivider
        block_id = blockID
    }
}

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

public struct SlackDataVisualization: SlackBlock {
    public struct Point: Encodable {
        public let label: String
        public let value: Double

        public init(label: String, value: Double) {
            self.label = label
            self.value = value
        }
    }

    public struct Series: Encodable {
        public let name: String
        public let data: [Point]

        public init(name: String, data: [Point]) {
            self.name = name
            self.data = data
        }
    }

    public struct Axis: Encodable {
        private let categories: [String]
        private let x_label, y_label: String?

        public init(categories: [String], xLabel: String? = nil, yLabel: String? = nil) {
            self.categories = categories
            x_label = xLabel
            y_label = yLabel
        }
    }

    public enum Chart: Encodable {
        case pie(segments: [Point])
        case bar(series: [Series], axisConfig: Axis)
        case area(series: [Series], axisConfig: Axis)
        case line(series: [Series], axisConfig: Axis)

        private enum Key: String, CodingKey { case type, segments, series, axisConfig = "axis_config" }

        public func encode(to encoder: Encoder) throws {
            var fields = encoder.container(keyedBy: Key.self)
            func encodeSeries(_ type: String, _ series: [Series], _ axis: Axis) throws {
                try fields.encode(type, forKey: .type)
                try fields.encode(series, forKey: .series)
                try fields.encode(axis, forKey: .axisConfig)
            }
            switch self {
            case .pie(let segments):
                try fields.encode("pie", forKey: .type)
                try fields.encode(segments, forKey: .segments)
            case .bar(let series, let axis): try encodeSeries("bar", series, axis)
            case .area(let series, let axis): try encodeSeries("area", series, axis)
            case .line(let series, let axis): try encodeSeries("line", series, axis)
            }
        }
    }

    private let type = "data_visualization"
    private let title: String
    private let chart: Chart
    private let block_id: String?

    public init(title: String, chart: Chart, blockID: String? = nil) {
        self.title = title
        self.chart = chart
        block_id = blockID
    }
}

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
    fileprivate var embedded: Self {
        var task = self
        task.type = nil
        task.block_id = nil
        return task
    }
}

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
