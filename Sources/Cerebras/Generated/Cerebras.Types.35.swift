public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageContent: Hashable, Sendable, JSON.Coded {
        public var image: String
        public var type: String

        public init(image: String, type: String) {
            self.image = image
            self.type = type
        }
    }
}
