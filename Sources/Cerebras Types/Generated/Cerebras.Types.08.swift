import Coder_Macros
public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperMessageRequest: Hashable, Sendable, JSON.Coded {
        public var content: Cerebras.DeveloperMessageRequest.Content
        @Absent(Cerebras.DeveloperMessageRequest.Role.developer)
        public let role: Cerebras.DeveloperMessageRequest.Role
        public var name: String?

        public init(content: Cerebras.DeveloperMessageRequest.Content, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .developer
        }

        private init(content: Cerebras.DeveloperMessageRequest.Content, role: Cerebras.DeveloperMessageRequest.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension Cerebras.DeveloperMessageRequest.Content.List {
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

extension Cerebras.DeveloperMessageRequest.Content {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cerebras.DeveloperMessageRequest.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cerebras.DeveloperMessageRequest.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cerebras.DeveloperMessageRequest.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case textContent(Cerebras.TextContent)
        indirect case imageUrlContent(Cerebras.ImageUrlContent)
        indirect case imageContent(Cerebras.ImageContent)
        case other(JSON)
    }
}

extension Cerebras.DeveloperMessageRequest.Role {
    public var description: String { rawValue }
}

extension Cerebras.DeveloperMessageRequest {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Cerebras.DeveloperMessageRequest.Content.List])
        case other(JSON)
    }
}

extension Cerebras.DeveloperMessageRequest {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}
