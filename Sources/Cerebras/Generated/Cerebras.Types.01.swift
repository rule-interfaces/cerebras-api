public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicModelsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Cerebras.PublicModel]
        public var object: String?

        public init(data: [Cerebras.PublicModel], object: String? = nil) {
            self.data = data
            self.object = object
        }
    }
}
