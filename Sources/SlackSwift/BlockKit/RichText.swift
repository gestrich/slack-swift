public struct SlackRichText: SlackBlock {
    private let type = "rich_text"
    public let elements: [Element]
    public let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, elements
        case blockID = "block_id"
    }

    public init(_ elements: [Element], blockID: String? = nil) {
        self.elements = elements
        self.blockID = blockID
    }

    public init(_ text: String, blockID: String? = nil) {
        self.init([.section([.text(text)])], blockID: blockID)
    }

    public enum ListStyle: String, Encodable { case bullet, ordered }
    public enum Broadcast: String, Encodable { case here, channel, everyone }
    public enum TagColor: String, Encodable { case gray, brown, purple, indigo, blue, green, yellow, orange, red }

    public enum Style: String {
        case bold, italic, strike, code, underline, highlight, unlink
        case clientHighlight = "client_highlight"
    }

    public enum Element: Encodable {
        case section([Inline])
        case quote([Inline], border: Bool? = nil)
        case preformatted([Code], language: String? = nil, border: Bool? = nil)
        case list(ListStyle, items: [[Inline]], indent: Int? = nil, offset: Int? = nil, border: Bool? = nil)

        private enum Key: String, CodingKey { case type, elements, style, indent, offset, border, language }

        public func encode(to encoder: Encoder) throws {
            var object = encoder.container(keyedBy: Key.self)
            switch self {
            case .section(let elements):
                try object.encode("rich_text_section", forKey: .type)
                try object.encode(elements, forKey: .elements)
            case .quote(let elements, let border):
                try object.encode("rich_text_quote", forKey: .type)
                try object.encode(elements, forKey: .elements)
                try object.encodeIfPresent(border.map { $0 ? 1 : 0 }, forKey: .border)
            case .preformatted(let elements, let language, let border):
                try object.encode("rich_text_preformatted", forKey: .type)
                try object.encode(elements, forKey: .elements)
                try object.encodeIfPresent(language, forKey: .language)
                try object.encodeIfPresent(border.map { $0 ? 1 : 0 }, forKey: .border)
            case .list(let style, let items, let indent, let offset, let border):
                try object.encode("rich_text_list", forKey: .type)
                try object.encode(items.map(Element.section), forKey: .elements)
                try object.encode(style, forKey: .style)
                try object.encodeIfPresent(indent, forKey: .indent)
                try object.encodeIfPresent(offset, forKey: .offset)
                try object.encodeIfPresent(border.map { $0 ? 1 : 0 }, forKey: .border)
            }
        }
    }

    public struct Code: Encodable {
        private let value: Inline

        public static func text(_ text: String, style: Set<Style> = []) -> Self {
            Self(value: .text(text, style: style))
        }

        public static func link(
            _ url: String, text: String? = nil, unsafe: Bool? = nil, fromLLM: Bool? = nil,
            isSlackURL: Bool? = nil, truncated: Bool? = nil, style: Set<Style> = []
        ) -> Self {
            Self(value: .link(url, text: text, unsafe: unsafe, fromLLM: fromLLM,
                              isSlackURL: isSlackURL, truncated: truncated, style: style))
        }

        public func encode(to encoder: Encoder) throws {
            try value.encode(to: encoder)
        }
    }

    public enum Citation: Encodable {
        case file(fileID: String, descriptor: String? = nil)
        case external(appName: String, appIconURL: String)
        case web(displayName: String, title: String? = nil, snippet: String? = nil)
        case message(channel: String, messageTS: String)
        case memory(memoryID: String)

        public func encode(to encoder: Encoder) throws {
            let fields: [String: String?]
            switch self {
            case .file(let id, let descriptor):
                fields = ["citation_type": "file", "file_id": id, "descriptor": descriptor]
            case .external(let name, let icon):
                fields = ["citation_type": "external", "app_name": name, "app_icon_url": icon]
            case .web(let name, let title, let snippet):
                fields = ["citation_type": "web", "display_name": name, "title": title, "snippet": snippet]
            case .message(let channel, let ts):
                fields = ["citation_type": "message", "channel": channel, "message_ts": ts]
            case .memory(let id):
                fields = ["citation_type": "memory", "memory_id": id]
            }
            try fields.compactMapValues { $0 }.encode(to: encoder)
        }
    }

    public struct Inline: Encodable {
        private struct Field: Encodable {
            let value: any Encodable

            func encode(to encoder: Encoder) throws {
                try value.encode(to: encoder)
            }
        }

        private var fields: [String: Field]

        private init(_ type: String, _ style: Set<Style>, _ values: [String: (any Encodable)?]) {
            fields = values.compactMapValues { $0.map(Field.init) }
            fields["type"] = Field(value: type)
            if !style.isEmpty {
                fields["style"] = Field(value: Dictionary(uniqueKeysWithValues: style.map { ($0.rawValue, true) }))
            }
        }

        public func encode(to encoder: Encoder) throws {
            try fields.encode(to: encoder)
        }

        public static func text(_ text: String, style: Set<Style> = []) -> Self {
            Self("text", style, ["text": text])
        }

        public static func link(
            _ url: String, text: String? = nil, unsafe: Bool? = nil, fromLLM: Bool? = nil,
            isSlackURL: Bool? = nil, truncated: Bool? = nil, style: Set<Style> = []
        ) -> Self {
            Self("link", style, ["url": url, "text": text, "unsafe": unsafe, "from_llm": fromLLM,
                                 "is_slack_url": isSlackURL, "truncated": truncated])
        }

        public static func emoji(_ name: String, unicode: String? = nil, url: String? = nil, style: Set<Style> = []) -> Self {
            Self("emoji", style, ["name": name, "unicode": unicode, "url": url])
        }

        public static func user(_ id: String, fromLLM: Bool? = nil, style: Set<Style> = []) -> Self {
            Self("user", style, ["user_id": id, "from_llm": fromLLM])
        }

        public static func userGroup(_ id: String, style: Set<Style> = []) -> Self {
            Self("usergroup", style, ["usergroup_id": id])
        }

        public static func team(_ id: String, style: Set<Style> = []) -> Self {
            Self("team", style, ["team_id": id])
        }

        public static func channel(_ id: String, tabID: String? = nil, fromLLM: Bool? = nil, style: Set<Style> = []) -> Self {
            Self("channel", style, ["channel_id": id, "tab_id": tabID, "from_llm": fromLLM])
        }

        public static func broadcast(_ range: Broadcast, style: Set<Style> = []) -> Self {
            Self("broadcast", style, ["range": range])
        }

        public static func date(
            timestamp: Int, format: String, timezone: String? = nil, url: String? = nil,
            fallback: String? = nil, style: Set<Style> = []
        ) -> Self {
            Self("date", style, ["timestamp": timestamp, "format": format, "timezone": timezone,
                                 "url": url, "fallback": fallback])
        }

        public static func color(_ value: String, style: Set<Style> = []) -> Self {
            Self("color", style, ["value": value])
        }

        public static func tag(_ text: String, color: TagColor? = nil, style: Set<Style> = []) -> Self {
            Self("tag", style, ["text": text, "color": color])
        }

        public static func citation(
            url: String, text: String, details: Citation, index: Int? = nil,
            fromLLM: Bool? = nil, isSlackURL: Bool? = nil
        ) -> Self {
            Self("citation", [], ["url": url, "text": text, "details": details, "index": index,
                                  "from_llm": fromLLM, "is_slack_url": isSlackURL])
        }

        public static func file(
            _ id: String, text: String? = nil, url: String? = nil,
            isSkillInvocation: Bool? = nil, style: Set<Style> = []
        ) -> Self {
            Self("file", style, ["file_id": id, "text": text, "url": url, "is_skill_invocation": isSkillInvocation])
        }

        public static func canvas(
            fileID: String, label: String? = nil, hideTitle: Bool? = nil, sectionID: String? = nil,
            text: String? = nil, url: String? = nil, isSkillInvocation: Bool? = nil, style: Set<Style> = []
        ) -> Self {
            Self("canvas", style, ["file_id": fileID, "label": label, "hide_title": hideTitle, "section_id": sectionID,
                                   "text": text, "url": url, "is_skill_invocation": isSkillInvocation])
        }

        public static func canvasUserMention(userID: String, threadID: String? = nil, style: Set<Style> = []) -> Self {
            Self("canvas_user_mention", style, ["user_id": userID, "thread_id": threadID])
        }

        public static func canvasMessageUnfurl(rootMessageTS: String, rootMessageChannel: String, style: Set<Style> = []) -> Self {
            Self("canvas_message_unfurl", style, ["root_message_ts": rootMessageTS, "root_message_channel": rootMessageChannel])
        }

        public static func listRecord(
            fileID: String, recordID: String? = nil, viewID: String? = nil,
            text: String? = nil, url: String? = nil, style: Set<Style> = []
        ) -> Self {
            Self("list_record", style, ["file_id": fileID, "record_id": recordID, "view_id": viewID, "text": text, "url": url])
        }

        public static func messageMention(
            channelID: String, messageTS: String, authorID: String? = nil, threadTS: String? = nil,
            text: String? = nil, url: String? = nil, style: Set<Style> = []
        ) -> Self {
            Self("message_mention", style, ["channel_id": channelID, "message_ts": messageTS, "author_id": authorID,
                                            "thread_ts": threadTS, "text": text, "url": url])
        }

        public static func workflowMention(
            workflowID: String, functionTriggerID: String, text: String, url: String? = nil,
            channelID: String? = nil, ts: String? = nil, style: Set<Style> = []
        ) -> Self {
            Self("workflow_mention", style, ["workflow_id": workflowID, "function_trigger_id": functionTriggerID,
                                             "text": text, "url": url, "channel_id": channelID, "ts": ts])
        }

        public static func workObjectMention(
            entityID: String, appID: String, text: String, url: String, iconURL: String? = nil,
            fullSizePreviewEnabled: Bool? = nil, productName: String? = nil, style: Set<Style> = []
        ) -> Self {
            Self("work_object_mention", style, ["entity_id": entityID, "app_id": appID, "text": text, "url": url,
                                                "icon_url": iconURL, "full_size_preview_enabled": fullSizePreviewEnabled,
                                                "product_name": productName])
        }

        public static func attachmentMention(
            url: String, text: String? = nil, appID: String? = nil, entityID: String? = nil,
            iconURL: String? = nil, channelID: String? = nil, ts: String? = nil,
            fullSizePreviewEnabled: Bool? = nil, iconName: String? = nil, referenceObjectType: String? = nil,
            productName: String? = nil, style: Set<Style> = []
        ) -> Self {
            Self("attachment_mention", style, ["url": url, "text": text, "app_id": appID, "entity_id": entityID,
                                                "icon_url": iconURL, "channel_id": channelID, "ts": ts,
                                                "full_size_preview_enabled": fullSizePreviewEnabled, "icon_name": iconName,
                                                "reference_object_type": referenceObjectType, "product_name": productName])
        }

        public static func salesforceDataField(
            recordID: String, fieldLabel: String? = nil, fieldAPIName: String? = nil,
            includeFieldLabel: Bool? = nil, style: Set<Style> = []
        ) -> Self {
            Self("salesforce_data_field", style, ["salesforce_record_id": recordID, "salesforce_field_label": fieldLabel,
                                                  "salesforce_field_api_name": fieldAPIName,
                                                  "salesforce_include_field_label": includeFieldLabel])
        }
    }
}

public struct SlackTable: SlackBlock {
    private let type = "table"
    public let rows: [[Cell]]
    public let columnSettings: [ColumnSettings]?
    public let blockID: String?

    private enum CodingKeys: String, CodingKey {
        case type, rows
        case columnSettings = "column_settings"
        case blockID = "block_id"
    }

    public init(rows: [[Cell]], columnSettings: [ColumnSettings]? = nil, blockID: String? = nil) {
        self.rows = rows
        self.columnSettings = columnSettings
        self.blockID = blockID
    }

    public enum Cell: Encodable {
        case rawText(String)
        case rawNumber(Double, text: String)
        case richText(SlackRichText)

        private enum Key: String, CodingKey { case type, text, value }

        public func encode(to encoder: Encoder) throws {
            switch self {
            case .rawText(let text):
                var object = encoder.container(keyedBy: Key.self)
                try object.encode("raw_text", forKey: .type)
                try object.encode(text, forKey: .text)
            case .rawNumber(let number, let text):
                var object = encoder.container(keyedBy: Key.self)
                try object.encode("raw_number", forKey: .type)
                try object.encode(number, forKey: .value)
                try object.encode(text, forKey: .text)
            case .richText(let block):
                try block.encode(to: encoder)
            }
        }
    }

    public struct ColumnSettings: Encodable {
        public enum Alignment: String, Encodable { case left, center, right }

        public let align: Alignment?
        public let isWrapped: Bool?

        private enum CodingKeys: String, CodingKey {
            case align
            case isWrapped = "is_wrapped"
        }

        public init(align: Alignment? = nil, isWrapped: Bool? = nil) {
            self.align = align
            self.isWrapped = isWrapped
        }
    }
}
