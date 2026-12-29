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

public extension SlackContainer {
    init(
        title: String? = nil, richTextTitle: SlackRichText? = nil, subtitle: SlackText? = nil,
        width: Width? = nil, icon: SlackImageElement? = nil,
        isCollapsible: Bool? = nil, defaultCollapsed: Bool? = nil,
        hasHeaderDivider: Bool? = nil, blockID: String? = nil,
        @SlackBlockBuilder content: () -> [any SlackBlock]
    ) {
        self.init(
            title: title, richTextTitle: richTextTitle, subtitle: subtitle, childBlocks: content(),
            width: width, icon: icon, isCollapsible: isCollapsible, defaultCollapsed: defaultCollapsed,
            hasHeaderDivider: hasHeaderDivider, blockID: blockID
        )
    }
}
