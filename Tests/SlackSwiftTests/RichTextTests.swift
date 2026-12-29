import XCTest
import SlackSwift

final class RichTextTests: XCTestCase {
    func testRichTextContainers() throws {
        let block = SlackRichText([
            .section([.text("Update", style: [.bold, .clientHighlight]), .emoji("wave")]),
            .list(.ordered, items: [[.user("U1")], [.channel("C2")]], indent: 1, offset: 2, border: true),
            .quote([.text("Hi")], border: false),
            .preformatted([.text("let n = 1"), .link("https://example.org")], language: "swift")
        ], blockID: "status")

        try assertJSON(block, """
        {
          "type": "rich_text", "block_id": "status", "elements": [
            {"type": "rich_text_section", "elements": [
              {"type": "text", "text": "Update", "style": {"bold": true, "client_highlight": true}},
              {"type": "emoji", "name": "wave"}
            ]},
            {"type": "rich_text_list", "style": "ordered", "indent": 1, "offset": 2, "border": 1, "elements": [
              {"type": "rich_text_section", "elements": [{"type": "user", "user_id": "U1"}]},
              {"type": "rich_text_section", "elements": [{"type": "channel", "channel_id": "C2"}]}
            ]},
            {"type": "rich_text_quote", "border": 0, "elements": [{"type": "text", "text": "Hi"}]},
            {"type": "rich_text_preformatted", "language": "swift", "elements": [
              {"type": "text", "text": "let n = 1"}, {"type": "link", "url": "https://example.org"}
            ]}
          ]
        }
        """)
    }

    func testInlineElements() throws {
        let elements: [SlackRichText.Inline] = [
            .broadcast(.here), .userGroup("S1"), .team("T2"), .color("#ABCDEF"), .tag("New", color: .blue),
            .date(timestamp: 123, format: "{date_num}", timezone: "UTC"), .file("F1"),
            .canvas(fileID: "F2", hideTitle: false), .canvasUserMention(userID: "U2"),
            .canvasMessageUnfurl(rootMessageTS: "1.2", rootMessageChannel: "C1"),
            .messageMention(channelID: "C1", messageTS: "2.3"), .listRecord(fileID: "F3", recordID: "R1"),
            .salesforceDataField(recordID: "R2"), .attachmentMention(url: "a", iconName: "alert"),
            .workflowMention(workflowID: "W1", functionTriggerID: "FT1", text: "Run"),
            .workObjectMention(entityID: "E1", appID: "A1", text: "Object", url: "b"),
            .citation(url: "c", text: "Ref", details: .message(channel: "C1", messageTS: "2.3"))
        ]
        try assertJSON(elements, """
        [
          {"type": "broadcast", "range": "here"}, {"type": "usergroup", "usergroup_id": "S1"},
          {"type": "team", "team_id": "T2"}, {"type": "color", "value": "#ABCDEF"},
          {"type": "tag", "text": "New", "color": "blue"},
          {"type": "date", "timestamp": 123, "format": "{date_num}", "timezone": "UTC"},
          {"type": "file", "file_id": "F1"}, {"type": "canvas", "file_id": "F2", "hide_title": false},
          {"type": "canvas_user_mention", "user_id": "U2"},
          {"type": "canvas_message_unfurl", "root_message_ts": "1.2", "root_message_channel": "C1"},
          {"type": "message_mention", "channel_id": "C1", "message_ts": "2.3"},
          {"type": "list_record", "file_id": "F3", "record_id": "R1"},
          {"type": "salesforce_data_field", "salesforce_record_id": "R2"},
          {"type": "attachment_mention", "url": "a", "icon_name": "alert"},
          {"type": "workflow_mention", "workflow_id": "W1", "function_trigger_id": "FT1", "text": "Run"},
          {"type": "work_object_mention", "entity_id": "E1", "app_id": "A1", "text": "Object", "url": "b"},
          {"type": "citation", "url": "c", "text": "Ref",
           "details": {"citation_type": "message", "channel": "C1", "message_ts": "2.3"}}
        ]
        """)
    }

    func testTableCellsAndColumnSettings() throws {
        let table = SlackTable(rows: [
            [.rawText("Item"), .rawText("Price")],
            [.richText(SlackRichText("Coffee")), .rawNumber(2.5, text: "$2.50")]
        ], columnSettings: [.init(), .init(align: .right, isWrapped: true)], blockID: "menu")

        try assertJSON(table, """
        {
          "type": "table", "block_id": "menu",
          "column_settings": [{}, {"align": "right", "is_wrapped": true}],
          "rows": [
            [{"type": "raw_text", "text": "Item"}, {"type": "raw_text", "text": "Price"}],
            [{"type": "rich_text", "elements": [
              {"type": "rich_text_section", "elements": [{"type": "text", "text": "Coffee"}]}
            ]}, {"type": "raw_number", "value": 2.5, "text": "$2.50"}]
          ]
        }
        """)
    }

    private func assertJSON<T: Encodable>(_ value: T, _ json: String, file: StaticString = #filePath, line: UInt = #line) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        let expected = try JSONSerialization.jsonObject(with: Data(json.utf8))
        let data = try JSONSerialization.data(withJSONObject: expected, options: [.sortedKeys])
        XCTAssertEqual(String(decoding: try encoder.encode(value), as: UTF8.self),
                       String(decoding: data, as: UTF8.self), file: file, line: line)
    }
}
