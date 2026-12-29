import Foundation

@resultBuilder
public enum SlackBlockBuilder {
    public static func buildExpression(_ block: any SlackBlock) -> [any SlackBlock] {
        [block]
    }

    public static func buildExpression(_ blocks: [any SlackBlock]) -> [any SlackBlock] {
        blocks
    }

    public static func buildBlock(_ parts: [any SlackBlock]...) -> [any SlackBlock] {
        parts.flatMap { $0 }
    }

    public static func buildOptional(_ part: [any SlackBlock]?) -> [any SlackBlock] {
        part ?? []
    }

    public static func buildEither(first: [any SlackBlock]) -> [any SlackBlock] {
        first
    }

    public static func buildEither(second: [any SlackBlock]) -> [any SlackBlock] {
        second
    }

    public static func buildArray(_ parts: [[any SlackBlock]]) -> [any SlackBlock] {
        parts.flatMap { $0 }
    }
}

public extension SlackBlockList {
    init(@SlackBlockBuilder _ content: () -> [any SlackBlock]) {
        self.init(content())
    }
}

public extension SlackAPIWebhooks {
    func post(
        fallback: String? = nil, webHook: URL? = nil,
        @SlackBlockBuilder blocks: () -> [any SlackBlock]
    ) async throws {
        try await post(blocks: blocks(), fallback: fallback, webHook: webHook)
    }
}
