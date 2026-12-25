public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrlContent: Hashable, Sendable, JSON.Coded {
        public var imageUrl: Cerebras.ImageUrl
        public var type: String

        public init(imageUrl: Cerebras.ImageUrl, type: String) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}
