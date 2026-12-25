public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextContent: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var type: String

        public init(text: String, type: String) {
            self.text = text
            self.type = type
        }
    }
}
