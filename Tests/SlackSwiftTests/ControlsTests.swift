import XCTest
import SlackSwift

final class ControlsTests: XCTestCase {
    private func payload(_ control: any SlackElement) throws -> [String: Any] {
        let data = try JSONEncoder().encode(control)
        return try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: Any])
    }

    func testControlTypes() throws {
        let options = [SlackOption("One", value: "1"), SlackOption("Two", value: "2")]
        let controls: [(String, any SlackElement)] = [
            ("button", SlackButton("Open")),
            ("icon_button", SlackIconButton("Remove")),
            ("feedback_buttons", SlackFeedbackButtons(
                positiveButton: .init("Helpful", value: "up"), negativeButton: .init("Unhelpful", value: "down")
            )),
            ("workflow_button", SlackWorkflowButton(
                "Run", actionID: "run", workflow: .init(trigger: .init(url: "https://example.org/workflow"))
            )),
            ("overflow", SlackOverflow(options: options)),
            ("checkboxes", SlackCheckboxes(options: options)),
            ("radio_buttons", SlackRadioButtons(options: options)),
            ("datepicker", SlackDatePicker()),
            ("datetimepicker", SlackDateTimePicker(initialDateTime: 123)),
            ("timepicker", SlackTimePicker(initialTime: "14:30")),
            ("static_select", SlackStaticSelect(options: options)),
            ("external_select", SlackExternalSelect()),
            ("conversations_select", SlackConversationsSelect()),
            ("channels_select", SlackChannelsSelect()),
            ("users_select", SlackUsersSelect()),
            ("multi_static_select", SlackMultiStaticSelect(options: options)),
            ("multi_external_select", SlackMultiExternalSelect()),
            ("multi_conversations_select", SlackMultiConversationsSelect()),
            ("multi_channels_select", SlackMultiChannelsSelect()),
            ("multi_users_select", SlackMultiUsersSelect()),
            ("file_input", SlackFileInput()),
            ("number_input", SlackNumberInput(isDecimalAllowed: true)),
            ("plain_text_input", SlackPlainTextInput()),
            ("rich_text_input", SlackRichTextInput(actionID: "compose")),
            ("email_text_input", SlackEmailInput()),
            ("url_text_input", SlackURLInput())
        ]
        for (type, control) in controls {
            let object = try payload(control)
            XCTAssertEqual(object["type"] as? String, type)
            XCTAssertFalse(object.values.contains { $0 is NSNull }, type)
        }
    }

    func testInteractiveBlocks() throws {
        let list = SlackBlockList([
            SlackActions([SlackButton("Open", actionID: "open"), SlackDatePicker(actionID: "date")]),
            SlackContextActions([SlackIconButton("Demo", actionID: "preview", disabled: true)]),
            SlackInput("Name", element: SlackPlainTextInput(actionID: "name"), optional: true, dispatchAction: true)
        ])
        let data = try JSONEncoder().encode(list)
        typealias Object = [String: Any]
        let blocks = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [Object])
        XCTAssertEqual(blocks.compactMap { $0["type"] as? String }, ["actions", "context_actions", "input"])
        let controls = try XCTUnwrap(blocks[0]["elements"] as? [Object])
        XCTAssertEqual(controls.compactMap { $0["action_id"] as? String }, ["open", "date"])
        let icons = try XCTUnwrap(blocks[1]["elements"] as? [Object])
        XCTAssertEqual(icons.first?["icon"] as? String, "trash")
        XCTAssertEqual(icons.first?["disabled"] as? Bool, true)
        XCTAssertEqual(blocks[2]["dispatch_action"] as? Bool, true)
        XCTAssertEqual((blocks[2]["element"] as? Object)?["action_id"] as? String, "name")
    }

    func testConfirmationAndDisabledReason() throws {
        let confirm = SlackConfirm(title: "Delete item?", text: .mrkdwn("*Permanent*"), confirm: "Delete", deny: "Cancel")
        let button = SlackButton("Delete", actionID: "delete", style: .danger, confirm: confirm, disabledReason: "Read only")
        let object = try payload(button)
        XCTAssertEqual(object["action_id"] as? String, "delete")
        XCTAssertEqual(object["style"] as? String, "danger")
        XCTAssertEqual(object["disabled"] as? Bool, true)
        let reason = try XCTUnwrap(object["disabled_reason"] as? [String: Any])
        XCTAssertEqual(reason["type"] as? String, "plain_text")
        XCTAssertEqual(reason["text"] as? String, "Read only")
        let dialog = try XCTUnwrap(object["confirm"] as? [String: [String: Any]])
        XCTAssertEqual(dialog["title"]?["type"] as? String, "plain_text")
        XCTAssertEqual(dialog["text"]?["type"] as? String, "mrkdwn")
    }

    func testMultiSelectAndDispatchOptions() throws {
        let select = SlackMultiConversationsSelect(
            initialConversations: ["C123"], filter: .init(include: [.public, .private], excludeBotUsers: true),
            maxSelectedItems: 3
        )
        let object = try payload(select)
        XCTAssertEqual(object["initial_conversations"] as? [String], ["C123"])
        XCTAssertEqual(object["max_selected_items"] as? Int, 3)
        let filter = try XCTUnwrap(object["filter"] as? [String: Any])
        XCTAssertEqual(filter["include"] as? [String], ["public", "private"])
        XCTAssertEqual(filter["exclude_bot_users"] as? Bool, true)
        let input = SlackPlainTextInput(dispatchActionConfig: .init([.enterPressed, .characterEntered]))
        let config = try XCTUnwrap(payload(input)["dispatch_action_config"] as? [String: [String]])
        XCTAssertEqual(config["trigger_actions_on"], ["on_enter_pressed", "on_character_entered"])
    }
}
