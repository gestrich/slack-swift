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
