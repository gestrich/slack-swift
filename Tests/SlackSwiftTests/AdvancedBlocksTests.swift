import XCTest
import SlackSwift

final class AdvancedBlocksTests: XCTestCase {
    private typealias Object = [String: Any]

    private func object(_ block: some SlackBlock) throws -> Object {
        let data = try JSONEncoder().encode(block)
        return try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? Object)
    }

    func testHomeTabBlocks() throws {
        let alert = try object(SlackAlert(.mrkdwn("*Attention*"), level: .warning))
        XCTAssertEqual(alert["type"] as? String, "alert")
        XCTAssertEqual(alert["level"] as? String, "warning")

        let auth = try object(SlackAuthProvider(
            value: "sample", name: "Sample", isConnected: false, authURL: "https://example.org/login",
            fallback: [SlackSection(.plainText("Sign in"))]
        ))
        XCTAssertEqual(auth["type"] as? String, "auth_provider")
        XCTAssertEqual(auth["is_connected"] as? Bool, false)
        XCTAssertEqual((auth["name"] as? Object)?["type"] as? String, "plain_text")
        XCTAssertEqual((auth["fallback"] as? [Object])?.first?["type"] as? String, "section")
    }

    func testCardsAndCarousel() throws {
        let card = SlackCard(
            title: .plainText("Summary"), body: .mrkdwn("*Ready*"), slackIcon: SlackIcon("check"),
            actions: [SlackButton("View", actionID: "view")]
        )
        let carousel = try object(SlackCarousel([card]))
        XCTAssertEqual(carousel["type"] as? String, "carousel")
        let item = try XCTUnwrap((carousel["elements"] as? [Object])?.first)
        XCTAssertEqual(item["type"] as? String, "card")
        XCTAssertEqual((item["slack_icon"] as? Object)?["name"] as? String, "check")
        XCTAssertEqual((item["actions"] as? [Object])?.first?["action_id"] as? String, "view")
    }

    func testLayoutAndContainer() throws {
        let group = SlackContainer(
            title: "Summary", childBlocks: [SlackHeader("Grand total"), SlackDivider()],
            width: .full, isCollapsible: true
        )
        let grid = try object(SlackLayout(
            label: "Grid", rows: [[.init(group, width: .wide, horizontalAlignment: .center)]],
            gridLines: .outer, blockID: "grid"
        ))
        XCTAssertEqual(grid["type"] as? String, "layout")
        XCTAssertEqual(grid["block_id"] as? String, "grid")
        let row = try XCTUnwrap((grid["rows"] as? [Object])?.first)
        let item = try XCTUnwrap((row["items"] as? [Object])?.first)
        XCTAssertEqual(item["horizontal_alignment"] as? String, "center")
        let container = try XCTUnwrap(item["block"] as? Object)
        XCTAssertEqual(container["type"] as? String, "container")
        XCTAssertEqual(container["is_collapsible"] as? Bool, true)
        let children = try XCTUnwrap(container["child_blocks"] as? [Object])
        XCTAssertEqual(children.compactMap { $0["type"] as? String }, ["header", "divider"])
    }

    func testDataTableCells() throws {
        let table = try object(SlackDataTable(caption: "Total", rows: [
            [.rawText("Quantity"), .rawText("Status"), .rawText("Action")],
            [.rawNumber(42, text: "42"), .richText(SlackRichText("Ready")),
             .action(SlackButton("Open", actionID: "open"), fallback: .rawText("Open"))]
        ], pageSize: 5, rowHeaderColumnIndex: 0))
        XCTAssertEqual(table["type"] as? String, "data_table")
        XCTAssertEqual(table["row_header_column_index"] as? Int, 0)
        let row = try XCTUnwrap((table["rows"] as? [[Object]])?.last)
        XCTAssertEqual(row.compactMap { $0["type"] as? String }, ["raw_number", "rich_text", "action_cell"])
        XCTAssertEqual((row.last?["fallback"] as? Object)?["type"] as? String, "raw_text")
    }

    func testChartShapes() throws {
        typealias Chart = SlackDataVisualization
        let points = [Chart.Point(label: "First", value: 5)]
        let series = [Chart.Series(name: "Results", data: points)]
        let axis = Chart.Axis(categories: ["First"], yLabel: "Count")
        let charts: [String: Chart.Chart] = [
            "bar": .bar(series: series, axisConfig: axis),
            "area": .area(series: series, axisConfig: axis),
            "line": .line(series: series, axisConfig: axis),
            "pie": .pie(segments: points)
        ]
        for (kind, chart) in charts {
            let block = try object(Chart(title: "Chart", chart: chart))
            XCTAssertEqual(block["type"] as? String, "data_visualization")
            let value = try XCTUnwrap(block["chart"] as? Object)
            XCTAssertEqual(value["type"] as? String, kind)
            if kind == "pie" {
                XCTAssertEqual((value["segments"] as? [Object])?.first?["value"] as? Int, 5)
                XCTAssertNil(value["series"])
            } else {
                XCTAssertEqual((value["axis_config"] as? Object)?["y_label"] as? String, "Count")
                XCTAssertEqual((value["series"] as? [Object])?.first?["name"] as? String, "Results")
            }
        }
    }

    func testPlanOmitsStandaloneTaskMetadata() throws {
        let card = SlackTaskCard(taskID: "check", title: "Checking", status: .inProgress, blockID: "standalone")
        let standalone = try object(card)
        XCTAssertEqual(standalone["type"] as? String, "task_card")
        XCTAssertEqual(standalone["block_id"] as? String, "standalone")
        let plan = try object(SlackPlan(title: "Plan", tasks: [card]))
        XCTAssertEqual(plan["type"] as? String, "plan")
        let task = try XCTUnwrap((plan["tasks"] as? [Object])?.first)
        XCTAssertNil(task["type"])
        XCTAssertNil(task["block_id"])
        XCTAssertEqual(task["status"] as? String, "in_progress")
        XCTAssertEqual(task["task_id"] as? String, "check")
    }
}
