struct SlackAnyElement: SlackElement {
    private let element: any SlackElement

    init(_ element: any SlackElement) {
        self.element = element
    }

    func encode(to encoder: Encoder) throws {
        try element.encode(to: encoder)
    }
}
