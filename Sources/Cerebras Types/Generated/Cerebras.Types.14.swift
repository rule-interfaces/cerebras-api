public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJSONObject: Hashable, Sendable, JSON.Coded {
        public let type: Cerebras.ResponseFormatJSONObject.TypeValue

        public init() {
            self.type = .jsonObject
        }

        private init(type: Cerebras.ResponseFormatJSONObject.TypeValue) {
            self.type = type
        }
    }
}

extension Cerebras.ResponseFormatJSONObject.TypeValue {
    public var description: String { rawValue }
}

extension Cerebras.ResponseFormatJSONObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonObject = "json_object"
    }
}
