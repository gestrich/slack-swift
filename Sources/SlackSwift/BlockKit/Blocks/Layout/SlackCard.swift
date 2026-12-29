public struct SlackCard: SlackBlock {
    private let type = "card"
    private let title, subtitle, body, subtext: SlackText?
    private let hero_image, icon: SlackImageElement?
    private let slack_icon: SlackIcon?
    private let actions: [SlackButton]?
    private let block_id: String?

    public init(
        title: SlackText? = nil, subtitle: SlackText? = nil, body: SlackText? = nil,
        subtext: SlackText? = nil, heroImage: SlackImageElement? = nil,
        icon: SlackImageElement? = nil, slackIcon: SlackIcon? = nil,
        actions: [SlackButton]? = nil, blockID: String? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.body = body
        self.subtext = subtext
        hero_image = heroImage
        self.icon = icon
        slack_icon = slackIcon
        self.actions = actions
        block_id = blockID
    }
}
