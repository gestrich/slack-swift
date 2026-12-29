public struct SlackImageElement: SlackElement {
    private let type = "image"
    private let altText: String
    private let imageURL: String?
    private let slackFile: [String: String]?

    private enum CodingKeys: String, CodingKey {
        case type
        case altText = "alt_text"
        case imageURL = "image_url"
        case slackFile = "slack_file"
    }

    public init(_ source: SlackImageSource, altText: String) {
        self.altText = altText
        switch source {
        case .url(let url):
            imageURL = url
            slackFile = nil
        case .fileID(let id):
            imageURL = nil
            slackFile = ["id": id]
        case .fileURL(let url):
            imageURL = nil
            slackFile = ["url": url]
        }
    }
}
