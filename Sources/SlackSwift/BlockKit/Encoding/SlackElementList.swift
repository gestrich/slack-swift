struct SlackElementList: Encodable {
    let elements: [any SlackElement]

    init(_ elements: [any SlackElement]) {
        self.elements = elements
    }

    func encode(to encoder: Encoder) throws {
        try elements.map(SlackAnyElement.init).encode(to: encoder)
    }
}
