public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextContent: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: Cerebras.TextContent.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: Cerebras.TextContent.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension Cerebras.TextContent.TypeValue {
    public var description: String { rawValue }
}

extension Cerebras.TextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
