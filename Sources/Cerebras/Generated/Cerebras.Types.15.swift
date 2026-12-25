public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJSONSchema: Hashable, Sendable, JSON.Coded {
        public var jsonSchema: Cerebras.JSONSchema
        public var type: String

        public init(jsonSchema: Cerebras.JSONSchema, type: String) {
            self.jsonSchema = jsonSchema
            self.type = type
        }
    }
}
