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
