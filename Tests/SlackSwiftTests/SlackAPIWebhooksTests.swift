import XCTest
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
@testable import SlackSwift

final class SlackAPIWebhooksTests: XCTestCase {
    private let defaultURL = URL(string: "https://example.org/default")!

    func testWebhookSelection() throws {
        let override = URL(string: "https://example.org/override")!
        let client = SlackAPIWebhooks(slackDefaultWebhookURL: defaultURL)
        XCTAssertEqual(try client.makeRequest(message: "hello", webHook: nil).url, defaultURL)
        XCTAssertEqual(try client.makeRequest(message: "hello", webHook: override).url, override)

        let withoutDefault = SlackAPIWebhooks()
        XCTAssertEqual(try withoutDefault.makeRequest(message: "hello", webHook: override).url, override)
        XCTAssertThrowsError(try withoutDefault.makeRequest(message: "hello", webHook: nil)) {
            guard case SlackAPIWebhooks.SlackAPIWebhooksError.missingWebHookURL = $0 else {
                return XCTFail("Unexpected error \($0)")
            }
        }
    }

    func testDefaultKeepsSlackFormattingAndExistingQuoteHandling() throws {
        let client = SlackAPIWebhooks(slackDefaultWebhookURL: defaultURL)
        let request = try client.makeRequest(message: "*Hello* \"Jane\"\nA+B & C", webHook: nil)
        let payload = try decode(request)
        XCTAssertEqual(payload["text"] as? String, "*Hello* Jane\nA+B & C")
        XCTAssertNil(payload["blocks"])
    }

    func testLiteralPreservesUserTextInPlainTextBlock() throws {
        let client = SlackAPIWebhooks(slackDefaultWebhookURL: defaultURL)
        let message = "Unknown user: +15550100123\nMessage: <!channel> <@U123> \"A+B=C&D\"\n*bold* \\ 😃"
        let request = try client.makeRequest(blocks: [SlackSection(.plainText(message))], fallback: nil, webHook: nil)
        let payload = try decode(request)
        XCTAssertNil(payload["text"])
        let blocks = try XCTUnwrap(payload["blocks"] as? [[String: Any]])
        XCTAssertEqual(blocks.count, 1)
        let block = try XCTUnwrap(blocks.first)
        XCTAssertEqual(block["type"] as? String, "section")
        let text = try XCTUnwrap(block["text"] as? [String: Any])
        XCTAssertEqual(text["type"] as? String, "plain_text")
        XCTAssertEqual(text["text"] as? String, message)
        XCTAssertEqual(text["emoji"] as? Bool, false)
    }

    func testWebhookBlockCountAndFallback() throws {
        let client = SlackAPIWebhooks(slackDefaultWebhookURL: defaultURL)
        let blocks = Array(repeating: SlackDivider(), count: 50)
        let request = try client.makeRequest(blocks: blocks, fallback: "Summary", webHook: nil)
        XCTAssertEqual(try decode(request)["text"] as? String, "Summary")
        for invalid in [[], blocks + [SlackDivider()]] {
            XCTAssertThrowsError(try client.makeRequest(blocks: invalid, fallback: nil, webHook: nil)) {
                guard case SlackAPIWebhooks.SlackAPIWebhooksError.invalidBlockCount(let count) = $0 else {
                    return XCTFail("Unexpected error \($0)")
                }
                XCTAssertEqual(count, invalid.count)
            }
        }
    }

    private func decode(_ request: URLRequest) throws -> [String: Any] {
        XCTAssertEqual(request.httpMethod, "POST")
        XCTAssertEqual(request.value(forHTTPHeaderField: "Content-Type"), "application/json")
        let body = try XCTUnwrap(request.httpBody)
        return try XCTUnwrap(JSONSerialization.jsonObject(with: body) as? [String: Any])
    }
}
