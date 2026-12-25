public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkAssistantToolCallFunction: Hashable, Sendable, JSON.Coded {
        public var arguments: String?
        public var name: String?

        public init(arguments: String? = nil, name: String? = nil) {
            self.arguments = arguments
            self.name = name
        }
    }
}
