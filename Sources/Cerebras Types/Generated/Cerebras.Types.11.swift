import Coder_Macros
public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolMessageRequest: Hashable, Sendable, JSON.Coded {
        public var content: Cerebras.ToolMessageRequest.Content
        @Absent(Cerebras.ToolMessageRequest.Role.tool)
        public let role: Cerebras.ToolMessageRequest.Role
        public var toolCallId: String
        public var name: String?

        public init(content: Cerebras.ToolMessageRequest.Content, toolCallId: String, name: String? = nil) {
            self.content = content
            self.toolCallId = toolCallId
            self.name = name
            self.role = .tool
        }

        private init(content: Cerebras.ToolMessageRequest.Content, role: Cerebras.ToolMessageRequest.Role, toolCallId: String, name: String?) {
            self.content = content
            self.role = role
            self.toolCallId = toolCallId
            self.name = name
        }
    }
}

extension Cerebras.ToolMessageRequest.Content.List {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textContent(try Cerebras.TextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .imageUrlContent(try Cerebras.ImageUrlContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .imageContent(try Cerebras.ImageContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textContent(let value): try Cerebras.TextContent.coder.json(value)
                case .imageUrlContent(let value): try Cerebras.ImageUrlContent.coder.json(value)
                case .imageContent(let value): try Cerebras.ImageContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cerebras.ToolMessageRequest.Content {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cerebras.ToolMessageRequest.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cerebras.ToolMessageRequest.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cerebras.ToolMessageRequest.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case textContent(Cerebras.TextContent)
        indirect case imageUrlContent(Cerebras.ImageUrlContent)
        indirect case imageContent(Cerebras.ImageContent)
        case other(JSON)
    }
}

extension Cerebras.ToolMessageRequest.Role {
    public var description: String { rawValue }
}

extension Cerebras.ToolMessageRequest {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Cerebras.ToolMessageRequest.Content.List])
        case other(JSON)
    }
}

extension Cerebras.ToolMessageRequest {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}
