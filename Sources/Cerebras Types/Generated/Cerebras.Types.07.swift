import Coder_Macros
public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemMessageRequest: Hashable, Sendable, JSON.Coded {
        public var content: Cerebras.SystemMessageRequest.Content
        @Absent(Cerebras.SystemMessageRequest.Role.system)
        public let role: Cerebras.SystemMessageRequest.Role
        public var name: String?

        public init(content: Cerebras.SystemMessageRequest.Content, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .system
        }

        private init(content: Cerebras.SystemMessageRequest.Content, role: Cerebras.SystemMessageRequest.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension Cerebras.SystemMessageRequest.Content.List {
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

extension Cerebras.SystemMessageRequest.Content {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cerebras.SystemMessageRequest.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cerebras.SystemMessageRequest.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cerebras.SystemMessageRequest.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case textContent(Cerebras.TextContent)
        indirect case imageUrlContent(Cerebras.ImageUrlContent)
        indirect case imageContent(Cerebras.ImageContent)
        case other(JSON)
    }
}

extension Cerebras.SystemMessageRequest.Role {
    public var description: String { rawValue }
}

extension Cerebras.SystemMessageRequest {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Cerebras.SystemMessageRequest.Content.List])
        case other(JSON)
    }
}

extension Cerebras.SystemMessageRequest {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}
