import XCTest
import SlackSwift

final class MessageBlocksTests: XCTestCase {
    func testMixedContentAndSectionFields() throws {
        let list = SlackBlockList([
            SlackHeader("Summary", level: 2, blockID: "heading"),
            SlackSection(.mrkdwn("*Reply*", verbatim: true), fields: [.plainText("A+B")],
                         accessory: SlackImageElement(.fileID("F123"), altText: "Detail"), expand: true),
            SlackDivider(),
            SlackSection(fields: [.plainText("One"), .plainText("Two")]),
            SlackContext([SlackImageElement(.url("https://example.org/icon.png"), altText: "Icon"),
                          SlackText.mrkdwn("_Details_")]),
            SlackMarkdown("**Summary**")
        ])
        let data = try JSONEncoder().encode(list)
        let expected = """
        [
          {"type":"header","block_id":"heading","level":2,"text":{"type":"plain_text","text":"Summary","emoji":false}},
          {"type":"section","fields":[{"type":"plain_text","text":"A+B","emoji":false}],
           "text":{"type":"mrkdwn","text":"*Reply*","verbatim":true},"expand":true,
           "accessory":{"type":"image","slack_file":{"id":"F123"},"alt_text":"Detail"}},
          {"type":"divider"},
          {"type":"section","fields":[{"type":"plain_text","text":"One","emoji":false},
                                      {"type":"plain_text","text":"Two","emoji":false}]},
          {"type":"context","elements":[{"type":"image","image_url":"https://example.org/icon.png","alt_text":"Icon"},
                                        {"type":"mrkdwn","text":"_Details_","verbatim":false}]},
          {"type":"markdown","text":"**Summary**"}
        ]
        """
        XCTAssertEqual(try JSONSerialization.jsonObject(with: data) as? NSArray,
                       try JSONSerialization.jsonObject(with: Data(expected.utf8)) as? NSArray)
    }

    func testMediaSourcesAndTitles() throws {
        let list = SlackBlockList([
            SlackImage(.fileURL("https://files.slack.com/example"), altText: "Figure", title: "Overview", blockID: "fig1"),
            SlackVideo("Demo", videoURL: "https://example.org/video", thumbnailURL: "https://example.org/thumb",
                       altText: "Clip", providerIconURL: "https://example.org/icon"),
            SlackFile(externalID: "example")
        ])
        let blocks = try XCTUnwrap(JSONSerialization.jsonObject(with: JSONEncoder().encode(list)) as? [[String: Any]])
        XCTAssertEqual(blocks[0]["slack_file"] as? [String: String], ["url": "https://files.slack.com/example"])
        XCTAssertEqual(blocks[0]["block_id"] as? String, "fig1")
        XCTAssertEqual((blocks[0]["title"] as? [String: Any])?["text"] as? String, "Overview")
        XCTAssertNil(blocks[0]["image_url"])
        XCTAssertEqual(blocks[1]["video_url"] as? String, "https://example.org/video")
        XCTAssertEqual(blocks[1]["provider_icon_url"] as? String, "https://example.org/icon")
        XCTAssertEqual(blocks[2] as? [String: String], ["type": "file", "source": "remote", "external_id": "example"])
    }
}
