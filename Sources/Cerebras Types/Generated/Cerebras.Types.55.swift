public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64?
        public var imageTokens: Int64?

        public init(cachedTokens: Int64? = nil, imageTokens: Int64? = nil) {
            self.cachedTokens = cachedTokens
            self.imageTokens = imageTokens
        }
    }
}
