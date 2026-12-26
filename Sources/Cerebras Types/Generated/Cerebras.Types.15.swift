public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJSONSchema: Hashable, Sendable, JSON.Coded {
        public var jsonSchema: Cerebras.JSONSchema
        public let type: Cerebras.ResponseFormatJSONSchema.TypeValue

        public init(jsonSchema: Cerebras.JSONSchema) {
            self.jsonSchema = jsonSchema
            self.type = .jsonSchema
        }

        private init(jsonSchema: Cerebras.JSONSchema, type: Cerebras.ResponseFormatJSONSchema.TypeValue) {
            self.jsonSchema = jsonSchema
            self.type = type
        }
    }
}

extension Cerebras.ResponseFormatJSONSchema.TypeValue {
    public var description: String { rawValue }
}

extension Cerebras.ResponseFormatJSONSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}
