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
}
