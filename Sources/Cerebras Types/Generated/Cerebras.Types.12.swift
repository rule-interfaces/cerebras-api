public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prediction: Hashable, Sendable, JSON.Coded {
        public var content: Cerebras.Prediction.Content
        public let type: Cerebras.Prediction.TypeValue

        public init(content: Cerebras.Prediction.Content) {
            self.content = content
            self.type = .content
        }

        private init(content: Cerebras.Prediction.Content, type: Cerebras.Prediction.TypeValue) {
            self.content = content
            self.type = type
        }
    }
}

extension Cerebras.Prediction.Content {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cerebras.TextContent.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cerebras.TextContent.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cerebras.Prediction.TypeValue {
    public var description: String { rawValue }
}

extension Cerebras.Prediction {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Cerebras.TextContent])
        case other(JSON)
    }
}

extension Cerebras.Prediction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case content
    }
}
