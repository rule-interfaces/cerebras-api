public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatText: Hashable, Sendable, JSON.Coded {
        public let type: Cerebras.ResponseFormatText.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: Cerebras.ResponseFormatText.TypeValue) {
            self.type = type
        }
    }
}

extension Cerebras.ResponseFormatText.TypeValue {
    public var description: String { rawValue }
}

extension Cerebras.ResponseFormatText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
