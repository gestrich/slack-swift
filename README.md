# SlackSwift

Send messages through Slack incoming webhooks and build [Block Kit](https://docs.slack.dev/reference/block-kit/blocks/) payloads in Swift.

## Post a message

```swift
import SlackSwift

let slack = SlackAPIWebhooks(slackDefaultWebhookURL: webhookURL)
try await slack.post(message: "*New reply*")

try await slack.post(fallback: "New reply") {
    SlackHeader("New reply")
    SlackSection(.mrkdwn("*From* a customer"))
    SlackDivider()
    SlackSection(.plainText(incomingMessage))
}
```

Use `.plainText` for user input. It preserves quotation marks, asterisks and mention syntax. The original `post(message:)` API keeps Slack formatting and removes double quotes for compatibility. An explicit `webHook:` overrides the default URL for that call.

Slack can use the optional top-level `fallback` for notifications and accessibility. Provide a useful summary or omit it to let Slack derive text from supported blocks. Keep untrusted messages in plain-text sections.

## Build a list or nest blocks

```swift
let pictures = [("Oslo", "oslo"), ("Parrot", "parrot")]
let preview = SlackBlockList {
    if !pictures.isEmpty {
        SlackContainer(title: "Pictures") {
            for (name, file) in pictures {
                let source = SlackImageSource.url("https://docs.slack.dev/img/logos/\(file).png")
                SlackSection(.plainText(name), accessory: SlackImageElement(source, altText: name))
            }
        }
    }
    SlackContext(.plainText("Image preview"))
}
try await slack.post(blocks: preview.blocks)
```

Use `SlackImage` for a standalone image. Use `SlackImageElement` for thumbnails, context icons and cards. Both accept a public URL, Slack file ID or Slack file URL.

## Block reference

| Source | Types |
| --- | --- |
| [Message blocks](Sources/SlackSwift/BlockKit/Blocks/Message) | Header, section, divider, Markdown, context, actions, context actions and input |
| [Media](Sources/SlackSwift/BlockKit/Blocks/Media) | Image, video and remote file |
| [Rich text](Sources/SlackSwift/BlockKit/Blocks/RichText) | Rich text and table |
| [Other blocks](Sources/SlackSwift/BlockKit/Blocks) | Alert, auth provider, card, carousel, container, layout, data table, data visualization, task card and plan |
| [Controls](Sources/SlackSwift/BlockKit/Elements) | Buttons, menus, selectors, pickers and inputs |
| [Composition objects](Sources/SlackSwift/BlockKit/Composition) | Options, confirmation dialogs, filters, image sources and workflows |

All block types conform to `SlackBlock`. Encode a `SlackBlockList` with `JSONEncoder` to produce a JSON array for another API, such as a modal or Home tab view. The webhook client checks for 1–50 top-level blocks. Slack validates individual fields, combinations and surfaces.

- [Alerts](https://docs.slack.dev/reference/block-kit/blocks/alert-block/) and [auth providers](https://docs.slack.dev/reference/block-kit/blocks/auth-provider-block/) belong in modals and Home tabs.
- Slack generates [file blocks](https://docs.slack.dev/reference/block-kit/blocks/file-block/) when sharing remote files. A webhook cannot create them.
- [Videos](https://docs.slack.dev/reference/block-kit/blocks/video-block/) require an authorized unfurl domain and the `links.embed:write` scope.
- Use separate messages for a plan and a standalone task card. Reserve pending status for tasks inside a plan.
- Posting interactive controls does not handle their callbacks. Configure [Slack interactivity](https://docs.slack.dev/interactivity/handling-user-interaction/) separately.

## Offline tests

Run `swift test --skip testDeleteMessages`. The existing `testDeleteMessages` is a manual integration test that deletes messages when configured with credentials.
