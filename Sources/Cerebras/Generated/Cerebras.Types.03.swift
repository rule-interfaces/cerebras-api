public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HuggingFaceModelsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Cerebras.HuggingFaceModel]
        public var object: String?

        public init(data: [Cerebras.HuggingFaceModel], object: String? = nil) {
            self.data = data
            self.object = object
        }
    }
}
