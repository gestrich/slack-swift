import SlackSwift
import XCTest

final class SlackBlockBuilderTests: XCTestCase {
    func testNestedBlocksMatchArrayEncoding() throws {
        let list = SlackBlockList {
            SlackContainer(title: "Review", isCollapsible: true) {
                SlackHeader("Current")
                for value in ["One", "Two"] {
                    SlackSection(.plainText(value))
                }
            }
        }
        let expected = SlackBlockList([SlackContainer(title: "Review", childBlocks: [
            SlackHeader("Current"), SlackSection(.plainText("One")), SlackSection(.plainText("Two"))
        ], isCollapsible: true)])
        let encoder = JSONEncoder()
        encoder.outputFormatting = .sortedKeys
        XCTAssertEqual(try encoder.encode(list), try encoder.encode(expected))
    }

    func testReusableGroupsConditionalsAndLoopsPreserveOrder() throws {
        let group: [any SlackBlock] = [SlackHeader("First"), SlackDivider()]
        for show in [true, false] {
            let list = SlackBlockList {
                group
                if show {
                    SlackContext(.plainText("A"))
                }
                for value in ["one", "two"] {
                    if show {
                        SlackSection(.plainText(value))
                    } else {
                        SlackMarkdown(value)
                    }
                }
            }
            let data = try JSONEncoder().encode(list)
            let items = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [[String: Any]])
            let expected = show ? ["header", "divider", "context", "section", "section"]
                                : ["header", "divider", "markdown", "markdown"]
            XCTAssertEqual(items.compactMap { $0["type"] as? String }, expected)
            XCTAssertEqual(items.suffix(2).compactMap {
                ($0["text"] as? [String: Any])?["text"] as? String ?? $0["text"] as? String
            }, ["one", "two"])
        }
    }
}
