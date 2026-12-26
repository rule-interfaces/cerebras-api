public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenRouterInfo: Hashable, Sendable, JSON.Coded {
        public var slug: String

        public init(slug: String) {
            self.slug = slug
        }
    }
}
