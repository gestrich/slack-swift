public struct SlackDispatchActionConfig: Encodable {
    public enum Trigger: String, Encodable {
        case enterPressed = "on_enter_pressed"
        case characterEntered = "on_character_entered"
    }

    private let trigger_actions_on: [Trigger]

    public init(_ triggers: [Trigger]) {
        trigger_actions_on = triggers
    }
}
