# slack_swift

An very limited implementation of a Slack client API written in Swift.

## Incoming webhooks

Pass `literal: true` for user input that may contain Slack mentions or formatting. Literal messages preserve quotes and use a single Slack `plain_text` section. The default keeps Slack formatting and removes double quotes as in earlier releases.

```swift
let slack = SlackAPIWebhooks(slackDefaultWebhookURL: webhookURL)
try await slack.post(message: "*New reply*")
try await slack.post(message: incomingMessage, literal: true)
```

An explicit `webHook:` URL overrides the default for that call.
