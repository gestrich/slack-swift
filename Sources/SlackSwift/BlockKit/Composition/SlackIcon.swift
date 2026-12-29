public struct SlackIcon: Encodable {
    private let type = "icon"
    private let name: String

    public init(_ name: String) {
        self.name = name
    }
}
