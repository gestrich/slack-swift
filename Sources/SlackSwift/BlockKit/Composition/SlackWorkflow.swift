public struct SlackWorkflow: Encodable {
    public struct Parameter: Encodable {
        private let name: String
        private let value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }

    public struct Trigger: Encodable {
        private let url: String
        private let customizable_input_parameters: [Parameter]?

        public init(url: String, parameters: [Parameter]? = nil) {
            self.url = url
            self.customizable_input_parameters = parameters
        }
    }

    private let trigger: Trigger

    public init(trigger: Trigger) {
        self.trigger = trigger
    }
}
